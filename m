Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796406859;
	b=A+OrsDH95SGbG6IJG1TeATlA+UX2Yzm4S72dvgoaE8uBK3hhxGM162tTSE/MZ+O1NsN/
	 GNjo3C2Mam7PRDtZzS10qYhy8MbKhYCBkNrj2Qw2cvi0383EPIIMdyNtQpTNw89RyCV9g
	 87TzVBNzCpxh51dDQ+R868cb/h3b7p3tSbDdrIGRNi/xZg/FsyR8lQT1+Jizn8iiSvFTB
	 0csOVhzALe37+CYfBx3X9Wc1YhcRO+H7a84g4ZCz5FUmX4ofAPf/0fjm5R5Hbfng6mybq
	 Xmbg+0ue0WvNJkemgRwmT1gMtDk2CKS2LvAZQ/1q+7yC36tkU5zuL4i6ROGuO61PlKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:Received:DKIM-Signature:Received:Received:
	 X-SNPS-Relay:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ma0PFy+D2Q3HyyD+4Nhd/igTukvY9/4XyC3qVENg77c=;
	b=n3CwsKHGx+H4RmipfcQJl5gc6mjqdF4NI9L4Hxpx8hrQpFvVxc4l0gouURC35a+CKH3y
	 UA6UlNT34MT3vt5i14sH7yBuejH/37G+HruX/4rWwXgeFTMK5KZRvrZA/4nKseC3wXKPL
	 f6bH5nvfAtSy6fkzsMMQN/t2Fjtk23CgXWHWuJj8BjzjY6NpFlauI1NrJanirrgfg6Mbb
	 FdFlo7McMBGmp5QsT6lwHkoAyPF3N6C5X/ARnyGUyriZwHydbmiE488NWb1aZy+Rdzzra
	 U3ZAudLN83BovSxa5OCz94dAxeQqXtsfanX62OHtkZ617EkySUtOKlJo89el0COBQ/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Kz7DK6fN;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=gZ+OpS1K;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=aSuR9oQQ;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991FD606A322;
	Fri,  4 Dec 2026 17:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991FD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Kz7DK6fN;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=gZ+OpS1K;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=aSuR9oQQ
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EpT3f3930871;
	Fri, 4 Dec 2026 09:53:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=ma0PFy+D2Q3HyyD+4Nhd/igTukvY9/4XyC3qVENg77c=; b=
	Kz7DK6fNUnJ0mXQDJvWgntiqgNJdFLxkct8sxLxFbjEJAn8dXMiLeTNQQ0Ardr96
	8DM6WuoGkynIJjXjZp7CYEODPrO4oe944INW352Pa7uPpHO7wAQrA9WZ31L67iKW
	evZT9v1OwnxbKGUmZ87v61Fayp9TW8kTukz81AHBsvk3FOkT8HYFl6kkvabONUaW
	jHrFmHp3FWYKqSJSSrlYU9/gAFZ6UbiAiMrbuGsFplfZCKinBo/+op5rXC6XJGEq
	gfzmeFttJjKXkGrKZNvRnP0mYkZpTepF6PEtx9xs9v3HDj+4WPce6DFf+2+Bv0bT
	7//mDOluw1C/lPdLZebQ6g==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jbq9kf6jt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796406801; bh=ma0PFy+D2Q3HyyD+4Nhd/igTukvY9/4XyC3qVENg77c=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=gZ+OpS1KYGbY72Y0Y1jxbIfZxsoy2oD8CZ3qb5oL6Ua+xAWE63/zQZfZOkDFLvBnL
	 QmMEY/mvNzxQlwrPqKhFidujkT0ZbMfK36L3qSn2iJ6xvNvb5u+Or4eSl1TkY4dtxd
	 /4Z+Cz3nioIlGaoExdKaIu4BpOvTeO8P00HREu5fwWzXaBj825Vsa1SI62uWc71K7o
	 qdC6AJIwRrTMiyUIernWup38ea+Xv6m5m3LjKS+g/F0w2ezd7/mRZOEWuF0sWeZ+DD
	 2VoCdQ/3HxXY4//t2+2nSQVbfPkfJMz/UIM/vQ/jFKE1Du7wV9wmh0Hk0VVo2cb+ne
	 TsebNut2IpnLg==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 590E74019C;
	Fri,  4 Dec 2026 17:53:20 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 4F084A0068;
	Fri,  4 Dec 2026 17:53:19 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=aSuR9oQQ;
	dkim-atps=neutral
Received: from CY3PR08CU001.outbound.protection.outlook.com (mail-cy3pr08cu00101.outbound.protection.outlook.com [40.93.6.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 13A4440137;
	Fri,  4 Dec 2026 17:53:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Iuwlalb+kVVqAxNzD31rGLcQQcBlcHrSmDX4NKmcSKsKgO/r38WYwXUXhMEOhF2ITDXyiJcDgDmZuRCPK3X4NGQ39nnzX6zPzmnUCMjSQoDkLKKC9VN2cgU4W0vRLwmVEm2kSuac2yM2INqJih3g9ufbXp5BSEJfEeUs6wO/R+2t/imA+oN77rCUjCZFxL7F+Hu3tmX3AOHs4riMRgwNiBZkLTg4wzK1M9G9JVUQJ86gRl9lTQQ+cj4L4XkJXFhZE2ktwYMLYImKST9ScPr6aCob3GQeQDZYFh2lSTNBATI+6PYSOD7QSF9sdE6Cv/TiHL9/Km3aprIttcKWQ4V/Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ma0PFy+D2Q3HyyD+4Nhd/igTukvY9/4XyC3qVENg77c=;
 b=GLcdkOo4Qu1QTsSRLmqMQrVeggX1eHP9l6DiIb0sS1/lrZTtOKRo8PCOPYYI+3AqoQyDKGjFb1ifKL3h2Alzf+WrqbFLRo/uc/XGutQ19wTasL5oAIfn9wZ5fsgwUncwWIe0STBjbYAvJ+5L/yoP2kMHtmYhQgmtmZfFLK6XoyOQBg1M7LMW9HsXNjdd8NWQiInWyYcKVhJwNMa3yb7+YELjGeiX7VeVgJhwVAF2oLVbfYiCQ0dV+qRlhfCPUgk2FnBp4zXWHAx8Io0d4VKA2Q5P9rWNx8lQ1Ylwp4TR/cbsPKtNiV5z2CEtwPrrVbLorNJlqr1GVD5BwohHIG9esw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ma0PFy+D2Q3HyyD+4Nhd/igTukvY9/4XyC3qVENg77c=;
 b=aSuR9oQQidLfejxu+kV8M7pdHPehZuD3o3LwMASohDx4IhMKPgnRpRyVVGDNvXJTUW1It4MsFEmhRGP8/QyD6Umft46kCH+8eYzfOJziljEvm4/hMMgRxoEG7RBc5hrCCT3ppgQ7ySLoW7k5V14Qp4MEwDRKL7Pbsrj3+doMmbs=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by PH0PR12MB5647.namprd12.prod.outlook.com (2603:10b6:510:144::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 17:53:11 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 17:53:11 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Frank Li <Frank.Li@nxp.com>,
        Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
        Peter Griffin <peter.griffin@linaro.org>,
        Sascha Hauer <s.hauer@pengutronix.de>
CC: Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "linux-samsung-soc@vger.kernel.org" <linux-samsung-soc@vger.kernel.org>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        =?utf-8?B?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Neal Gompa <neal@gompa.dev>, Xu Yang <xu.yang_2@nxp.com>,
        "asahi@lists.linux.dev" <asahi@lists.linux.dev>,
        "imx@lists.linux.dev" <imx@lists.linux.dev>,
        Fabio Estevam <festevam@gmail.com>
Subject: [PATCH v2 3/3] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Thread-Topic: [PATCH v2 3/3] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Thread-Index: AQHdhBhTDD4cQc2JCUGVyvoixkZ7Tg==
Date: Fri, 4 Dec 2026 17:53:10 +0000
Message-ID:
 <155384a42eae3bd8648d79a7435642190440984a.1796406074.git.Thinh.Nguyen@synopsys.com>
References: <cover.1796406074.git.Thinh.Nguyen@synopsys.com>
In-Reply-To: <cover.1796406074.git.Thinh.Nguyen@synopsys.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|PH0PR12MB5647:EE_
x-ms-office365-filtering-correlation-id: 3b1965dd-7d62-4d95-0f02-08df522f7632
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|38070700021|10067099003|56012099006|261021123027099003|260925021311599003|260925021911599003|261022105027099003|261021121427099003|261028144727099003|260925022911599003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info:
 0gHNdR7InMpmGuKW7KpPptwuFjsiPJ5EJF3Sh2XzvAg7IRkEdMgtBIIjC0UfqNU3qVkPRmLPWEodGfF9IciKjCmJFbvChR4+K5iPmHEES3xFJ7hRaC+w9sV0fbfHeHgvaWq49bcDfyldplFHrgOWBYYiG969i7LhmZb1m7+hwq3XE0isUwGq6Uzvvty0fbUW/rECifsx2z79ApA77jSpI1SspUVlNa3cedJ08LFROnxCTo8y1zJ3hrDOPpG4IuPYrsete1XGLf3Le3RMC2R2A1gHpMKx1RzEXtyTSIxW1lV4cHGOA0BM6MuDWF/GYUiPqYiQNTPt3uSiH/REeFRZ6BNu0PAzpqgBguqM8axnAZ3m34lfCGKIxuqkJT+jcHKiQJ6GwEVnhFMyB+VZY85DWpgDxA+/ruDPhZM2dla36BwS3xC2G8w9QizWTv+NWLmsWaCX5HufzpLbVDAVC+wg4CtAHdVB0RBYMknbDNrUj6rMX+5jidPstVFHMiEk4r7tIMTcJGqsBP1it40IhMZ+KN07k6Xr5ACU45XehWNTV59Ov3pQfSBkF8gAiTh7JdmeDgDFmx3bBRRaRaerXsYlrj7LhNdnVj/GJaKHWaTdEhI1QdG7MrcBfxCAlYFxuN7CYX6asRO0jUGJgD3qyR7Fvaqd+zkV4UbjR2RqNjBXNzCUfcwq/XkYLISS7HxSC8r4560i2i+dTl4sD9XLCZdMW6O4SqAsQBXXVRECxYo1kJ0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261021123027099003)(260925021311599003)(260925021911599003)(261022105027099003)(261021121427099003)(261028144727099003)(260925022911599003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?S1BZYjVCU1NRdVZvcHN4cWpTeVUvbElMV3BMaWFlNFFyUkRUaDlDTk8vYXBY?=
 =?utf-8?B?cnRuMGh1U2pxeURxbmdjNkgrRXlLck5MK0wvOUUyaVFOZDU4L1loVFFpaFRP?=
 =?utf-8?B?ZHRnVXJBb3dqb3NBNDRrK0lVVTdwVU9OY1NWaDFzL0lqbStsY2grM0FYWUZM?=
 =?utf-8?B?YXRibW5aMmVaZVJwUnhvWkxKUWkxMWtEODlKT3krLy9PWkpBalRNSFh4bUYy?=
 =?utf-8?B?Rm5YUGozUy9MMzA1WG1aSFFSTk80QmdadVlobm1HZGFmcmNxb0ZPc3M5Mnp0?=
 =?utf-8?B?djVPVVBWcXFwNjVQUGtVaDdYMzgvN3Vwbm9OdkNNRWN3QlN0TFpCSDd1aVM4?=
 =?utf-8?B?V2E4M3VMdkRVOGFySmtxVmJ4NEwyMnlGZ0pPSjA1UUdOT3ZUQkxOU3VjbTRj?=
 =?utf-8?B?Ym5KNmpyRDk3WDlMWnFOK0ZFUXhGVGlIR2V6aE1xcXBoZXAySzc2QWx2cHBt?=
 =?utf-8?B?Z3IxMHp6dkd5M2hzVitxamI5dmVkeFhEMENRRk1VOFUxMDZQQmdMK3lJRUs0?=
 =?utf-8?B?RktKT1kxOURneHMwKzYxV28xNlp5VTgwd21aRUJqSDVncWhLMVFXallCdzBh?=
 =?utf-8?B?ckdhQm9ISDd4VFNwdWI5RllrSENZdS9HSEJ6WE5mNnBUZ3h6cXVicVZiS1RS?=
 =?utf-8?B?QVhaUDZnRHc0dityOUZ6ZGg3S3RBUkk1V20xM3gzR29oQnlCZlI4cGJiOU93?=
 =?utf-8?B?UTZlYU82WE00VERrU2NiN1JGd2puWFFuOWkzTWZXQ3V4N3BYVWI0MXJ0YnFM?=
 =?utf-8?B?SGllMlFPYkNrY2o0aDBwb2VjSFN2MEtIUWJGY1pZb01YNGFKWnk2WnN4NFFV?=
 =?utf-8?B?cllHVkluMjFUMVNaWFhzbVc5dytlTGNhbDZUYWhETW1ZajRCUWtsTnBQMWZt?=
 =?utf-8?B?K05MdzFqc2RxSDhYbjRIVUhZbm42U09RdkZiMmt6S05hMVJOK1BmcENzOVVI?=
 =?utf-8?B?R2hzdFBkNjU3cEcvYW50NW5Dd2E1eFdWVWdjNVBva0MrSStCT05Mak9VbFo4?=
 =?utf-8?B?azhPWDFvOHJsUncyNmNvNlpwY2kyaWVjbWdTOStHdG11T2NEUWt2c2NjQUdo?=
 =?utf-8?B?Rkd4VHFiMWczQjl3SjJTV1hvQmhKdHpOa0txRUxxVXEzK256b1hSNlJ6RlNi?=
 =?utf-8?B?SDlSUkxWdEdMWEtNZUZvMjQ2NFpoWU50alh6eU1CaExHak1xQnUycEVpV1pu?=
 =?utf-8?B?bkk3VmdxTC92V294NHJjNXB1RTdlUk1DWnQzcytGVW1WWm82bkFhOWRXUHFu?=
 =?utf-8?B?b1AxNmNpUTlHOHE2K2E3SCtKNEErZ09pRXNoY0VvK3dDZHRIUnBNeEJVZjQ2?=
 =?utf-8?B?eUFiSTNJSWxDQVRIUFpxOWltcCt0ZlNhV2tTeVcxeEMyeGZVT1VLa2JiU2VF?=
 =?utf-8?B?QzE5c0xBdUhGRGhpY3l1T2pzQ0FmTk1lcHVPYVl3NnBVWENZOThRK0xQa3Bx?=
 =?utf-8?B?Vi80RlZWZHc4dG9VMFkvVnFmRGZlNGJKdnpIOUYzbHJyblRqYmFpWkFIcGVN?=
 =?utf-8?B?STNQMjdtTi94MnBnU0YvemVVeFIwSDZQYldoeG5LSy9xSndBYVBJTzJLNWc3?=
 =?utf-8?B?S051OUx2aTFMY2RpRktSbUpiSzFMVWhaWFNCMjlSSlZiaVp3TWNaZDFPMHU4?=
 =?utf-8?B?MjhPTDluOC8vSkRXV3g0bWgrVjNIUXVSVTBmaDdyUHRjNWhTb0xpY2sxZmlm?=
 =?utf-8?B?Y0h0K3E0REFRdWlxZThvbDZqbnR0OHUxN1JaVnRoSnlXZnZxMG03RG42WWVQ?=
 =?utf-8?B?SkpsZjR3NHMzRTNDK2VJSWF6ZmwzOEl1MHMzWm5hQ2tQWlZIVitHR0FzOVBz?=
 =?utf-8?B?aW9qcGhXdEVlclF6OUhEQXhuTG40MGVpUlRtc2FvakhVS1pwZFJqMFVTc1Zn?=
 =?utf-8?B?MjBlTngrb29PTEEvUElEQUFGbjJjZE1RMlNpQUR2YWxBMmlVUkJFejB6VUtQ?=
 =?utf-8?B?ZFN0OTc4Q2NpNmZmc1M0VWxialpTSnczTGxCYm5xN0lIVGRHMmh6NnBTN3VS?=
 =?utf-8?B?WENVbVNYU2JpL3huWk9sSFdpdURWck55a0FyOTBUVEc5dHB5eER2WkhLMmJy?=
 =?utf-8?B?Q1pKcXVQc0IxVmVDYXZDejJpTG94aFU5T2E3UFBKdW1TRWxuS0xXaXZwdEdT?=
 =?utf-8?B?dWJaRTl1VHcxRzRWWWJ3ayt6L1hma2s1WmRIdEZvKzZNY3RCVVhrQmJxVzBo?=
 =?utf-8?B?eDNMbndBWU1HUXRzbER4L0RCWDMwczNlVWFsem04eDhtOHVqcjZZQlU2TFZz?=
 =?utf-8?B?ZVBqNGRzeGxvTWk0cStOdnBiUU9jMmlCK1d3R3BDRDdSWGJQQXlCeHh1SXE0?=
 =?utf-8?B?TXhHVmhuY0NJakJ6MUxJeXhUTlhNNHJkNHluRklWakFTeTJ5Ny96dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <07061C099B79394593C3AD37BF4300A7@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	l3QCsnubem/o4nr4qAOypzyJ9/tJYRbXmNYW3YpvYEMO27In5nS6/fpZWSnUjyeOQEu4QalOqLVyc5bNq/4R6L/SHe2Np4Bt4x4Ikv2bga05IpNr+DfIR6gK7fSRxu2cGISOmzoWJft6uR+z7eSSVYluaigx9j72aYx6r2rJJiwju7R+8wqDqdIKydsvE6J8LyIiAGVG3FHniZgKMaPIyFWAxiyav1XUa2ZV8yBzR5xrf1XoXBGMRXX16+xu4lOM3HYU/dZ2HEaiSFiQ038HSAY8gSP2+ap6RmbPLkxheV+CBA6sx6axOflyXrrrWt4iWyb6fLbYMQvojDjrEGKfEA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	c+X08YpXE5pfutD4DkYqkXCwhkLboUoHkzSyNvLiV/wD/WQj23yN3KDLWd8wNhgUQ89KpouIpEKmk+qZ1ER/31hPVTNVdYxYCOKsllQratyg4r3ywsJCOWByNQSFgyZJPPY51iD1BdR/qLUCVGddFi2vPvjHySegHw8Q6oop9sSkp378LOs4n0qBEXaqWU2WSYo5naiHpjYizPAv1GDV84iUfgCCKNsGhYoIkwCZ+hCys1aOTFgf84rPldUGmXcHtLf8f+zOeF/3G4ASF4ZCXbTqQ9l7sVD7vmAJ8gnOrkpJvQW/HGFQRNMPaghHzBuxep881jsXZH/UuIvpO220lxMcc+DsnzSoupkQMQ37pWDlz1eNYNgeSi76RctrsPhSFyrweaiZc6tsdKT4q20Iafjs+GWD9FaWyyXpzZSm/rFLZrIohf+RjUzg6ne9P9Z2lpRTwRysBsXe17V+JHDpT3c3KmfBLXqgeiHDw6Z391iHEkwMSTSDoD1G7+zKDrE8e1IU76Z3Ilc6ysXHN79a9YzSvsPPxe3Ie/hjh3jqLhK2ILl0ayOv7dLILb/bEJAoY/SCwAeLHqx+ojJJrfuiUod4+MQl82LmdSOU/XHducZ6HgfOo4jdTZAtMjz7Gox1UcyXO2p17hoJwvnTgF8yDQ==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b1965dd-7d62-4d95-0f02-08df522f7632
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 17:53:10.9735
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 68IWgvAmhYh06gaJ2B9DCdw8th9DPwSLI+zM1ubX/Y5d7VgVhDnbqcX/qUboKS4eepOyrAFrNnAthgOhaaolRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB5647
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MSBTYWx0ZWRfX5zPrCe/RcF8H
 LbiBIwlO6PDcLbzErRPg+ukye85pcZSxcYCWBvM1EkYQ3cA1rUZNM5UP32zVhrJlwsotr70Mpld
 vgm0jAN4rwG7n8LOJX6FcTa6R7YpTusYquHpwoeRAyCKy2Tr36LFwH1lHbOzacej7jv1SLA5W6j
 Bm6iu1vFPTINhBeuiq2iCmHrTzJJwMj8DDC+22uJDTlmGl+ojsztn3mulMP8wv8s9P/mkXJLd+l
 d9K5K69ugimCm93ZoGkwYCh4rcTvSDB3CFpGUCAq1A1HYE2Pwqdwwnmh/yrkVFfA9Dc5efPdrSh
 hYav9FCgh3DUDRs1PAZyPaKcs/sFy8xuEsaFS6Uxn2FfHF/FfkI4O3RBVXMBoTvJNRqjM7jlfnh
 V37Ru+7j1hf3w8nM70jSn/YfrKWraDRzRMEGt2EzCAV0Tlfs1K3mQDVsw2VR1AuJUNj2Jw1PprO
 ZXnFPtUbW0PUNmlo18g==
X-Proofpoint-ORIG-GUID: Die2zgI9-edWC_fL-GUB4-wRs5ff5RD2
X-Proofpoint-GUID: Die2zgI9-edWC_fL-GUB4-wRs5ff5RD2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MSBTYWx0ZWRfXzc2OAsHpuEgk
 pmoAdRndZJKIUj4EsD40gV0gW3IRgKeyO8lvCzKeXHNLuENBa0gf4+wxjuVzM0bItB93tAqCncK
 8xlbgDHD2iXr1VlqqEdgOsOiGo2X4Ss=
X-Authority-Analysis: v=2.4 cv=T5IZ3PKQ c=1 sm=1 tr=0 ts=6b12fe12 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=jIQo8A4GAAAA:8 a=8AirrxEcAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=wnT3-xbhDSBBi7irBFUA:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 spamscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 phishscore=0 adultscore=0 suspectscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040071

c3RydWN0IGR3YzNfcHJvcGVydGllcyBob2xkcyBhbGwgZ2x1ZS1vdmVycmlkYWJsZSBwcm9wZXJ0
aWVzLCBidXQgZ2x1ZQ0KZHJpdmVycyBjYW4gb25seSBzZXQgbmVlZHNfZnVsbF9yZWluaXQgYW5k
IGdzYnVzY2ZnMF9yZXFpbmZvLg0KDQpSZXBsYWNlIHRoZSBwcm9wZXJ0aWVzIHZhbHVlIGluIHN0
cnVjdCBkd2MzX3Byb2JlX2RhdGEgd2l0aCBhDQpmaXh1cF9wcm9wZXJ0aWVzKCkgaG9vay4gVGhl
IGNvcmUgY2FsbHMgaXQgYWZ0ZXIgcmVhZGluZyB0aGUgRFQNCnByb3BlcnRpZXMsIHNvIGdsdWUg
ZHJpdmVycyBjYW4gc2V0IHByb3BlcnRpZXMgdGhhdCBEVCBkb2VzIG5vdA0KcHJvdmlkZSwgb3Ig
b3ZlcnJpZGUgRFQgdmFsdWVzLCBpbmNsdWRpbmcgY2xlYXJpbmcgdGhlbSwgdG8gY29ycmVjdA0K
YnJva2VuIFNvQyBzZXR0aW5ncy4gQ29udmVydCBpbXgsIGxzMTAyOGEgYW5kIHFjb20gdG8gdGhl
IGhvb2suDQoNClNpZ25lZC1vZmYtYnk6IFRoaW5oIE5ndXllbiA8VGhpbmguTmd1eWVuQHN5bm9w
c3lzLmNvbT4NClRlc3RlZC1ieTogWHUgWWFuZyA8eHUueWFuZ18yQG54cC5jb20+ICMgZHdjMy1p
bXguYw0KUmV2aWV3ZWQtYnk6IEZyYW5rIExpIDxGcmFuay5MaUBueHAuY29tPg0KQWNrZWQtYnk6
IFN2ZW4gUGV0ZXIgPHN2ZW5Aa2VybmVsLm9yZz4NClRlc3RlZC1ieTogS3Jpc2huYSBLdXJhcGF0
aSA8a3Jpc2huYS5rdXJhcGF0aUBvc3MucXVhbGNvbW0uY29tPg0KUmV2aWV3ZWQtYnk6IEFuZHLD
qSBEcmFzemlrIDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+DQotLS0NCiBDaGFuZ2VzIGluIHYy
Og0KIC0gQ29udmVydCBkd2MzLXFjb20gc2tpcF9waHlfaW5pdCB0byB0aGUgZml4dXBfcHJvcGVy
dGllcygpIGhvb2sNCiAtIENvbGxlY3QgdGFncw0KDQogZHJpdmVycy91c2IvZHdjMy9jb3JlLmMg
ICAgICAgICAgICAgIHwgMjEgKysrKystLS0tLS0tLS0tLS0tLS0tDQogZHJpdmVycy91c2IvZHdj
My9kd2MzLWFwcGxlLmMgICAgICAgIHwgIDEgLQ0KIGRyaXZlcnMvdXNiL2R3YzMvZHdjMy1nZW5l
cmljLXBsYXQuYyB8IDE5ICsrKysrKysrKysrLS0tLS0tLS0NCiBkcml2ZXJzL3VzYi9kd2MzL2R3
YzMtZ29vZ2xlLmMgICAgICAgfCAgMSAtDQogZHJpdmVycy91c2IvZHdjMy9kd2MzLWlteC5jICAg
ICAgICAgIHwgIDkgKysrKysrKy0tDQogZHJpdmVycy91c2IvZHdjMy9kd2MzLXFjb20uYyAgICAg
ICAgIHwgIDkgKysrKysrKy0tDQogZHJpdmVycy91c2IvZHdjMy9nbHVlLmggICAgICAgICAgICAg
IHwgMTAgKysrKy0tLS0tLQ0KIDcgZmlsZXMgY2hhbmdlZCwgMzQgaW5zZXJ0aW9ucygrKSwgMzYg
ZGVsZXRpb25zKC0pDQoNCmRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuYyBiL2Ry
aXZlcnMvdXNiL2R3YzMvY29yZS5jDQppbmRleCA4OTAxY2EzYTZkMTkuLjQ1ZjFkMTczN2ZkNCAx
MDA2NDQNCi0tLSBhL2RyaXZlcnMvdXNiL2R3YzMvY29yZS5jDQorKysgYi9kcml2ZXJzL3VzYi9k
d2MzL2NvcmUuYw0KQEAgLTE3MTUsMjcgKzE3MTUsMTQgQEAgc3RhdGljIHZvaWQgZHdjM19jb3Jl
X2V4aXRfbW9kZShzdHJ1Y3QgZHdjMyAqZHdjKQ0KIAlkd2MzX3NldF9wcnRjYXAoZHdjLCBEV0Mz
X0dDVExfUFJUQ0FQX0RFVklDRSwgdHJ1ZSk7DQogfQ0KIA0KLXN0YXRpYyB2b2lkIGR3YzNfZ2V0
X3NvZnR3YXJlX3Byb3BlcnRpZXMoc3RydWN0IGR3YzMgKmR3YywNCi0JCQkJCSBjb25zdCBzdHJ1
Y3QgZHdjM19wcm9wZXJ0aWVzICpwcm9wZXJ0aWVzKQ0KK3N0YXRpYyB2b2lkIGR3YzNfZ2V0X3Nv
ZnR3YXJlX3Byb3BlcnRpZXMoc3RydWN0IGR3YzMgKmR3YykNCiB7DQogCXN0cnVjdCBkZXZpY2Ug
KnRtcGRldjsNCiAJdTE2IGdzYnVzY2ZnMF9yZXFpbmZvOw0KIAlpbnQgcmV0Ow0KIA0KLQlpZiAo
cHJvcGVydGllcy0+bmVlZHNfZnVsbF9yZWluaXQpDQotCQlkd2MtPm5lZWRzX2Z1bGxfcmVpbml0
ID0gdHJ1ZTsNCi0NCi0JaWYgKHByb3BlcnRpZXMtPnNraXBfcGh5X2luaXQpDQotCQlkd2MtPnNr
aXBfcGh5X2luaXQgPSB0cnVlOw0KLQ0KIAlkd2MtPmdzYnVzY2ZnMF9yZXFpbmZvID0gRFdDM19H
U0JVU0NGRzBfUkVRSU5GT19VTlNQRUNJRklFRDsNCiANCi0JaWYgKHByb3BlcnRpZXMtPmdzYnVz
Y2ZnMF9yZXFpbmZvICE9DQotCSAgICBEV0MzX0dTQlVTQ0ZHMF9SRVFJTkZPX1VOU1BFQ0lGSUVE
KSB7DQotCQlkd2MtPmdzYnVzY2ZnMF9yZXFpbmZvID0gcHJvcGVydGllcy0+Z3NidXNjZmcwX3Jl
cWluZm87DQotCQlyZXR1cm47DQotCX0NCi0NCiAJLyoNCiAJICogSXRlcmF0ZSBvdmVyIGFsbCBw
YXJlbnQgbm9kZXMgZm9yIGZpbmRpbmcgc3dub2RlIHByb3BlcnRpZXMNCiAJICogYW5kIG5vbi1E
VCAobm9uLUFCSSkgcHJvcGVydGllcy4NCkBAIC0yMzQ0LDcgKzIzMzEsMTAgQEAgaW50IGR3YzNf
Y29yZV9wcm9iZShjb25zdCBzdHJ1Y3QgZHdjM19wcm9iZV9kYXRhICpkYXRhKQ0KIAlkd2MtPnJl
Z3Nfc2l6ZQk9IHJlc291cmNlX3NpemUoJmR3Y19yZXMpOw0KIA0KIAlkd2MzX2dldF9wcm9wZXJ0
aWVzKGR3Yyk7DQotCWR3YzNfZ2V0X3NvZnR3YXJlX3Byb3BlcnRpZXMoZHdjLCAmZGF0YS0+cHJv
cGVydGllcyk7DQorCWR3YzNfZ2V0X3NvZnR3YXJlX3Byb3BlcnRpZXMoZHdjKTsNCisNCisJaWYg
KGRhdGEtPmZpeHVwX3Byb3BlcnRpZXMpDQorCQlkYXRhLT5maXh1cF9wcm9wZXJ0aWVzKGR3Yywg
JmR3Yy0+cHJvcGVydGllcyk7DQogDQogCWlmIChkd2MtPnN5c2Rldl9pc19wYXJlbnQpDQogCQlk
d2MtPnN5c2RldiA9IGR3Yy0+ZGV2LT5wYXJlbnQ7DQpAQCAtMjUwNSw3ICsyNDk1LDYgQEAgc3Rh
dGljIGludCBkd2MzX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpDQogDQogCXBy
b2JlX2RhdGEuZHdjID0gZHdjOw0KIAlwcm9iZV9kYXRhLnJlcyA9IHJlczsNCi0JcHJvYmVfZGF0
YS5wcm9wZXJ0aWVzID0gRFdDM19ERUZBVUxUX1BST1BFUlRJRVM7DQogDQogCXJldHVybiBkd2Mz
X2NvcmVfcHJvYmUoJnByb2JlX2RhdGEpOw0KIH0NCmRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9k
d2MzL2R3YzMtYXBwbGUuYyBiL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1hcHBsZS5jDQppbmRleCAw
MzVhZWViMDVkZDguLmNmYjFmNmJlMDU4MyAxMDA2NDQNCi0tLSBhL2RyaXZlcnMvdXNiL2R3YzMv
ZHdjMy1hcHBsZS5jDQorKysgYi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtYXBwbGUuYw0KQEAgLTE4
MSw3ICsxODEsNiBAQCBzdGF0aWMgaW50IGR3YzNfYXBwbGVfY29yZV9wcm9iZShzdHJ1Y3QgZHdj
M19hcHBsZSAqYXBwbGVkd2MpDQogCXByb2JlX2RhdGEucmVzID0gYXBwbGVkd2MtPm1taW9fcmVz
b3VyY2U7DQogCXByb2JlX2RhdGEuaWdub3JlX2Nsb2Nrc19hbmRfcmVzZXRzID0gdHJ1ZTsNCiAJ
cHJvYmVfZGF0YS5za2lwX2NvcmVfaW5pdF9tb2RlID0gdHJ1ZTsNCi0JcHJvYmVfZGF0YS5wcm9w
ZXJ0aWVzID0gRFdDM19ERUZBVUxUX1BST1BFUlRJRVM7DQogDQogCXJldCA9IGR3YzNfY29yZV9w
cm9iZSgmcHJvYmVfZGF0YSk7DQogCWlmIChyZXQpDQpkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2Iv
ZHdjMy9kd2MzLWdlbmVyaWMtcGxhdC5jIGIvZHJpdmVycy91c2IvZHdjMy9kd2MzLWdlbmVyaWMt
cGxhdC5jDQppbmRleCBhZDA5MDY1ODI1MDUuLjljNzc2MmJlMzg5OSAxMDA2NDQNCi0tLSBhL2Ry
aXZlcnMvdXNiL2R3YzMvZHdjMy1nZW5lcmljLXBsYXQuYw0KKysrIGIvZHJpdmVycy91c2IvZHdj
My9kd2MzLWdlbmVyaWMtcGxhdC5jDQpAQCAtMzMsNyArMzMsOCBAQCBzdHJ1Y3QgZHdjM19nZW5l
cmljIHsNCiANCiBzdHJ1Y3QgZHdjM19nZW5lcmljX2NvbmZpZyB7DQogCWludCAoKmluaXQpKHN0
cnVjdCBkd2MzX2dlbmVyaWMgKmR3YzNnKTsNCi0Jc3RydWN0IGR3YzNfcHJvcGVydGllcyBwcm9w
ZXJ0aWVzOw0KKwl2b2lkICgqZml4dXBfcHJvcGVydGllcykoc3RydWN0IGR3YzMgKmR3YywNCisJ
CQkJIHN0cnVjdCBkd2MzX3Byb3BlcnRpZXMgKnByb3BzKTsNCiB9Ow0KIA0KICNkZWZpbmUgdG9f
ZHdjM19nZW5lcmljKGQpIGNvbnRhaW5lcl9vZigoZCksIHN0cnVjdCBkd2MzX2dlbmVyaWMsIGR3
YykNCkBAIC0xMzcsMTIgKzEzOCwxMCBAQCBzdGF0aWMgaW50IGR3YzNfZ2VuZXJpY19wcm9iZShz
dHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQ0KIAlwcm9iZV9kYXRhLmlnbm9yZV9jbG9ja3Nf
YW5kX3Jlc2V0cyA9IHRydWU7DQogDQogCXBsYXRfY29uZmlnID0gb2ZfZGV2aWNlX2dldF9tYXRj
aF9kYXRhKGRldik7DQotCWlmICghcGxhdF9jb25maWcpIHsNCi0JCXByb2JlX2RhdGEucHJvcGVy
dGllcyA9IERXQzNfREVGQVVMVF9QUk9QRVJUSUVTOw0KKwlpZiAoIXBsYXRfY29uZmlnKQ0KIAkJ
Z290byBjb3JlX3Byb2JlOw0KLQl9DQogDQotCXByb2JlX2RhdGEucHJvcGVydGllcyA9IHBsYXRf
Y29uZmlnLT5wcm9wZXJ0aWVzOw0KKwlwcm9iZV9kYXRhLmZpeHVwX3Byb3BlcnRpZXMgPSBwbGF0
X2NvbmZpZy0+Zml4dXBfcHJvcGVydGllczsNCiAJaWYgKHBsYXRfY29uZmlnLT5pbml0KSB7DQog
CQlyZXQgPSBwbGF0X2NvbmZpZy0+aW5pdChkd2MzZyk7DQogCQlpZiAocmV0KQ0KQEAgLTIyMCwx
NiArMjE5LDIwIEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZGV2X3BtX29wcyBkd2MzX2dlbmVyaWNf
ZGV2X3BtX29wcyA9IHsNCiANCiBzdGF0aWMgY29uc3Qgc3RydWN0IGR3YzNfZ2VuZXJpY19jb25m
aWcgc3BhY2VtaXRfazFfZHdjMyA9IHsNCiAJLmluaXQgPSBkd2MzX3NwYWNlbWl0X2sxX2luaXQs
DQotCS5wcm9wZXJ0aWVzID0gRFdDM19ERUZBVUxUX1BST1BFUlRJRVMsDQogfTsNCiANCitzdGF0
aWMgdm9pZCBkd2MzX2xzMTAyOGFfZml4dXBfcHJvcGVydGllcyhzdHJ1Y3QgZHdjMyAqZHdjLA0K
KwkJCQkJICBzdHJ1Y3QgZHdjM19wcm9wZXJ0aWVzICpwcm9wcykNCit7DQorCXByb3BzLT5nc2J1
c2NmZzBfcmVxaW5mbyA9IDB4MjIyMjsNCit9DQorDQogc3RhdGljIGNvbnN0IHN0cnVjdCBkd2Mz
X2dlbmVyaWNfY29uZmlnIGZzbF9sczEwMjhfZHdjMyA9IHsNCi0JLnByb3BlcnRpZXMuZ3NidXNj
ZmcwX3JlcWluZm8gPSAweDIyMjIsDQorCS5maXh1cF9wcm9wZXJ0aWVzID0gZHdjM19sczEwMjhh
X2ZpeHVwX3Byb3BlcnRpZXMsDQogfTsNCiANCiBzdGF0aWMgY29uc3Qgc3RydWN0IGR3YzNfZ2Vu
ZXJpY19jb25maWcgZWljNzcwMF9kd2MzID0gIHsNCiAJLmluaXQgPSBkd2MzX2VpYzc3MDBfaW5p
dCwNCi0JLnByb3BlcnRpZXMgPSBEV0MzX0RFRkFVTFRfUFJPUEVSVElFUywNCiB9Ow0KIA0KIHN0
YXRpYyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNlX2lkIGR3YzNfZ2VuZXJpY19vZl9tYXRjaFtdID0g
ew0KZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1nb29nbGUuYyBiL2RyaXZlcnMv
dXNiL2R3YzMvZHdjMy1nb29nbGUuYw0KaW5kZXggNjdlZGE3ZjBkNTI4Li4yMTNjMDMwNDhhYTAg
MTAwNjQ0DQotLS0gYS9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtZ29vZ2xlLmMNCisrKyBiL2RyaXZl
cnMvdXNiL2R3YzMvZHdjMy1nb29nbGUuYw0KQEAgLTQ0MCw3ICs0NDAsNiBAQCBzdGF0aWMgaW50
IGR3YzNfZ29vZ2xlX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpDQogCXByb2Jl
X2RhdGEuZHdjID0gJmdvb2dsZS0+ZHdjOw0KIAlwcm9iZV9kYXRhLnJlcyA9IHJlczsNCiAJcHJv
YmVfZGF0YS5pZ25vcmVfY2xvY2tzX2FuZF9yZXNldHMgPSB0cnVlOw0KLQlwcm9iZV9kYXRhLnBy
b3BlcnRpZXMgPSBEV0MzX0RFRkFVTFRfUFJPUEVSVElFUzsNCiAJcmV0ID0gZHdjM19jb3JlX3By
b2JlKCZwcm9iZV9kYXRhKTsNCiAJaWYgKHJldCkgIHsNCiAJCXJldCA9IGRldl9lcnJfcHJvYmUo
ZGV2LCByZXQsICJmYWlsZWQgdG8gcmVnaXN0ZXIgRFdDMyBDb3JlXG4iKTsNCmRpZmYgLS1naXQg
YS9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtaW14LmMgYi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtaW14
LmMNCmluZGV4IDY0ZGExMjFhOGY3Ni4uMzk2ZDc2MzExMTIwIDEwMDY0NA0KLS0tIGEvZHJpdmVy
cy91c2IvZHdjMy9kd2MzLWlteC5jDQorKysgYi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtaW14LmMN
CkBAIC0xOTIsNiArMTkyLDEyIEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgc29mdHdhcmVfbm9kZSBk
d2MzX2lteF9zd25vZGUgPSB7DQogCS5wcm9wZXJ0aWVzID0gZHdjM19pbXhfcHJvcGVydGllcywN
CiB9Ow0KIA0KK3N0YXRpYyB2b2lkIGR3YzNfaW14X2ZpeHVwX3Byb3BlcnRpZXMoc3RydWN0IGR3
YzMgKmR3YywNCisJCQkJICAgICAgc3RydWN0IGR3YzNfcHJvcGVydGllcyAqcHJvcHMpDQorew0K
Kwlwcm9wcy0+bmVlZHNfZnVsbF9yZWluaXQgPSB0cnVlOw0KK30NCisNCiBzdGF0aWMgaW50IGR3
YzNfaW14X3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpDQogew0KIAlzdHJ1Y3Qg
ZGV2aWNlCQkqZGV2ID0gJnBkZXYtPmRldjsNCkBAIC0yNjUsOCArMjcxLDcgQEAgc3RhdGljIGlu
dCBkd2MzX2lteF9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQ0KIA0KIAlwcm9i
ZV9kYXRhLnJlcyA9IHJlczsNCiAJcHJvYmVfZGF0YS5kd2MgPSBkd2M7DQotCXByb2JlX2RhdGEu
cHJvcGVydGllcyA9IERXQzNfREVGQVVMVF9QUk9QRVJUSUVTOw0KLQlwcm9iZV9kYXRhLnByb3Bl
cnRpZXMubmVlZHNfZnVsbF9yZWluaXQgPSB0cnVlOw0KKwlwcm9iZV9kYXRhLmZpeHVwX3Byb3Bl
cnRpZXMgPSBkd2MzX2lteF9maXh1cF9wcm9wZXJ0aWVzOw0KIA0KIAlyZXQgPSBkd2MzX2NvcmVf
cHJvYmUoJnByb2JlX2RhdGEpOw0KIAlpZiAocmV0KSB7DQpkaWZmIC0tZ2l0IGEvZHJpdmVycy91
c2IvZHdjMy9kd2MzLXFjb20uYyBiL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1xY29tLmMNCmluZGV4
IDg1MGUzNzdhYWFiNi4uZDlmN2JmY2RjMGNkIDEwMDY0NA0KLS0tIGEvZHJpdmVycy91c2IvZHdj
My9kd2MzLXFjb20uYw0KKysrIGIvZHJpdmVycy91c2IvZHdjMy9kd2MzLXFjb20uYw0KQEAgLTY4
Nyw2ICs2ODcsMTIgQEAgc3RhdGljIHN0cnVjdCBkd2MzX2dsdWVfb3BzIGR3YzNfcWNvbV9nbHVl
X29wcyA9IHsNCiAJLnByZV9ydW5fc3RvcAk9IGR3YzNfcWNvbV9ydW5fc3RvcF9ub3RpZmllciwN
CiB9Ow0KIA0KK3N0YXRpYyB2b2lkIGR3YzNfcWNvbV9maXh1cF9wcm9wZXJ0aWVzKHN0cnVjdCBk
d2MzICpkd2MsDQorCQkJCSAgICAgICBzdHJ1Y3QgZHdjM19wcm9wZXJ0aWVzICpwcm9wcykNCit7
DQorCXByb3BzLT5za2lwX3BoeV9pbml0ID0gdHJ1ZTsNCit9DQorDQogc3RhdGljIGludCBkd2Mz
X3Fjb21fcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikNCiB7DQogCXN0cnVjdCBk
d2MzX3Byb2JlX2RhdGEJcHJvYmVfZGF0YSA9IHt9Ow0KQEAgLTc5Niw4ICs4MDIsNyBAQCBzdGF0
aWMgaW50IGR3YzNfcWNvbV9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQ0KIAlw
cm9iZV9kYXRhLmR3YyA9ICZxY29tLT5kd2M7DQogCXByb2JlX2RhdGEucmVzID0gJnJlczsNCiAJ
cHJvYmVfZGF0YS5pZ25vcmVfY2xvY2tzX2FuZF9yZXNldHMgPSB0cnVlOw0KLQlwcm9iZV9kYXRh
LnByb3BlcnRpZXMgPSBEV0MzX0RFRkFVTFRfUFJPUEVSVElFUzsNCi0JcHJvYmVfZGF0YS5wcm9w
ZXJ0aWVzLnNraXBfcGh5X2luaXQgPSB0cnVlOw0KKwlwcm9iZV9kYXRhLmZpeHVwX3Byb3BlcnRp
ZXMgPSBkd2MzX3Fjb21fZml4dXBfcHJvcGVydGllczsNCiAJcmV0ID0gZHdjM19jb3JlX3Byb2Jl
KCZwcm9iZV9kYXRhKTsNCiAJaWYgKHJldCkgIHsNCiAJCXJldCA9IGRldl9lcnJfcHJvYmUoZGV2
LCByZXQsICJmYWlsZWQgdG8gcmVnaXN0ZXIgRFdDMyBDb3JlXG4iKTsNCmRpZmYgLS1naXQgYS9k
cml2ZXJzL3VzYi9kd2MzL2dsdWUuaCBiL2RyaXZlcnMvdXNiL2R3YzMvZ2x1ZS5oDQppbmRleCBi
N2NlMTk2ZTg0ZWEuLmU1NmZlZTY4ZTRiYyAxMDA2NDQNCi0tLSBhL2RyaXZlcnMvdXNiL2R3YzMv
Z2x1ZS5oDQorKysgYi9kcml2ZXJzL3VzYi9kd2MzL2dsdWUuaA0KQEAgLTksMTAgKzksNiBAQA0K
ICNpbmNsdWRlIDxsaW51eC90eXBlcy5oPg0KICNpbmNsdWRlICJjb3JlLmgiDQogDQotI2RlZmlu
ZSBEV0MzX0RFRkFVTFRfUFJPUEVSVElFUyAoKHN0cnVjdCBkd2MzX3Byb3BlcnRpZXMpewkJXA0K
LQkuZ3NidXNjZmcwX3JlcWluZm8gPSBEV0MzX0dTQlVTQ0ZHMF9SRVFJTkZPX1VOU1BFQ0lGSUVE
LAlcDQotCX0pDQotDQogLyoqDQogICogZHdjM19wcm9iZV9kYXRhOiBJbml0aWFsaXphdGlvbiBw
YXJhbWV0ZXJzIHBhc3NlZCB0byBkd2MzX2NvcmVfcHJvYmUoKQ0KICAqIEBkd2M6IFJlZmVyZW5j
ZSB0byBkd2MzIGNvbnRleHQgc3RydWN0dXJlDQpAQCAtMjEsMTQgKzE3LDE2IEBADQogICoJCWJl
IGlnbm9yZWQgYnkgdGhlIERXQzMgY29yZSwgYXMgdGhleSBhcmUgbWFuYWdlZCBieSB0aGUgZ2x1
ZQ0KICAqIEBza2lwX2NvcmVfaW5pdF9tb2RlOiBTa2lwIHRoZSBmaW5hbCBpbml0aWFsaXphdGlv
biBvZiB0aGUgdGFyZ2V0IG1vZGUsIGFzDQogICoJCWl0IG11c3QgYmUgbWFuYWdlZCBieSB0aGUg
Z2x1ZQ0KLSAqIEBwcm9wZXJ0aWVzOiBkd2MzIHNvZnR3YXJlIG1hbmFnZSBwcm9wZXJ0aWVzDQor
ICogQGZpeHVwX3Byb3BlcnRpZXM6IG9wdGlvbmFsIGhvb2sgdG8gc2V0IG9yIG92ZXJyaWRlIHBy
b3BlcnRpZXMgYWZ0ZXINCisgKgkJdGhlIGNvcmUgcmVhZHMgdGhlbSBmcm9tIERUDQogICovDQog
c3RydWN0IGR3YzNfcHJvYmVfZGF0YSB7DQogCXN0cnVjdCBkd2MzICpkd2M7DQogCXN0cnVjdCBy
ZXNvdXJjZSAqcmVzOw0KIAlib29sIGlnbm9yZV9jbG9ja3NfYW5kX3Jlc2V0czsNCiAJYm9vbCBz
a2lwX2NvcmVfaW5pdF9tb2RlOw0KLQlzdHJ1Y3QgZHdjM19wcm9wZXJ0aWVzIHByb3BlcnRpZXM7
DQorCXZvaWQgKCpmaXh1cF9wcm9wZXJ0aWVzKShzdHJ1Y3QgZHdjMyAqZHdjLA0KKwkJCQkgc3Ry
dWN0IGR3YzNfcHJvcGVydGllcyAqcHJvcHMpOw0KIH07DQogDQogLyoqDQotLSANCjIuNTMuMA0K
