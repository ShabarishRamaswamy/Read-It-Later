import { useEffect } from 'react';
import { NativeModules } from 'react-native';

const { SharedReader } = NativeModules;

useEffect(() => {
  const fetchSharedData = async () => {
    try {
      const shared = await SharedReader.getSharedItems();
      if (shared) {
        console.log('Shared content:', shared);
        // You can now store it in local state or AsyncStorage
      }
    } catch (e) {
      console.error('Error reading shared data:', e);
    }
  };

  fetchSharedData();
}, []);
