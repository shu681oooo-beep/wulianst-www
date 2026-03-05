import type { Schema, Struct } from '@strapi/strapi';

export interface FeatureFeature extends Struct.ComponentSchema {
  collectionName: 'components_feature_features';
  info: {
    displayName: 'Feature';
    icon: 'bell';
  };
  attributes: {
    description: Schema.Attribute.Text;
    icon: Schema.Attribute.String;
    title: Schema.Attribute.String;
  };
}

export interface SpecSpec extends Struct.ComponentSchema {
  collectionName: 'components_spec_specs';
  info: {
    displayName: 'spec';
  };
  attributes: {
    name: Schema.Attribute.String;
    value: Schema.Attribute.String;
  };
}

declare module '@strapi/strapi' {
  export module Public {
    export interface ComponentSchemas {
      'feature.feature': FeatureFeature;
      'spec.spec': SpecSpec;
    }
  }
}
