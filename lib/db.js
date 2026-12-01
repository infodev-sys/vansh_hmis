import { PrismaClient } from '@prisma/client';
const g=globalThis; export const db=g.hmisPrisma??new PrismaClient(); if(process.env.NODE_ENV!=='production')g.hmisPrisma=db;
