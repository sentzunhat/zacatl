import { MongoClient, ObjectId } from 'mongodb';
import { describe, expect, it } from 'vitest';

import { Mongoose, Schema } from '@zacatl/third-party/databases/mongoose';

describe('native MongoDB driver and Mongoose coexistence', () => {
  it('reads and updates the same document through independent driver/BSON majors', async () => {
    const uri = process.env['MONGO_DB_CONNECTION_STRING'];
    if (!uri) throw new Error('MongoDB test server URI missing');

    const dbName = 'zacatl-mongodb-coexistence';
    const client = new MongoClient(uri);
    const mongoose = new Mongoose();
    try {
      await client.connect();
      await mongoose.connect(uri, { dbName });
      const collection = client.db(dbName).collection<{ name: string }>('items');
      const Model = mongoose.model(
        'CoexistenceItem',
        new Schema({ name: { type: String, required: true } }),
        'items',
      );

      const nativeId = new ObjectId();
      await collection.insertOne({ _id: nativeId, name: 'native' });

      // BSON instances belong to their driver major; cross the boundary with a string ID.
      const record = await Model.findById(nativeId.toHexString()).exec();
      expect(record?.name).toBe('native');
      await Model.updateOne({ _id: nativeId.toHexString() }, { name: 'mongoose' }).exec();
      expect((await collection.findOne({ _id: nativeId }))?.name).toBe('mongoose');
      await collection.deleteOne({ _id: nativeId });
      expect(await Model.findById(nativeId.toHexString()).exec()).toBeNull();
    } finally {
      try {
        await mongoose.disconnect();
      } finally {
        await client.close();
      }
    }
  });
});
