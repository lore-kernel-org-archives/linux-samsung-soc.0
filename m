Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796406850;
	b=rRvbXBjrvy8mOvwodr4pyqcdheo2SoIl0mOwmThZCdHi4/NXDVLTmFj3oVzy8fu09EqK
	 dxu9H+VtyPb5vpfKoC9zB7+53T16u69tZIAyJ24MzU6hS0iDXu/m/2TaIQeMjT3Vfauht
	 D4xPVmvgY0fWJk7JWJoP4nVF3FrmK3cU9kSECrvKAX2T7WaphremzNb5DH3HJT7+0tnW7
	 pukC5Up45Yy3rcKWgtJb8/C5EryC49EQ0HfknB2odqxIj0Hi8IppVSxl+YhESaZWv0i9f
	 3bUMSpfgLSXPEG0FxliwXAK73Ua6rM9bApvPDkLvV8r/nbmGxOTzP231joBk7ujB1PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:Received:DKIM-Signature:Received:Received:
	 X-SNPS-Relay:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dkAyCi5mFIaf707Pr55f6b0Su/K1MpefloSRz8QGiAs=;
	b=XlFsqw3gQYf1NDQUb7n4eQ1btO/ily8jpoRQY8yk+0eSMRMZ2fK703h5CPQDDfDYmw0i
	 js5crfVHE7DrvM7aj689EdwwwdDTpW1dNNUIdY3evvRmW5yp2PHHyVZorqSVh1bCwcykE
	 hdxIxPFtazZ/Wt0zJcO0ZUUM145INPzoN0mtOjj9pcMDlQ6gil6bhhZIFO5JK+E0O2Dxe
	 ObttqShnS/Odzvsa3cP/3/y03MdpFg/n5l2rXryYgxaK4lacThstfNn6MqM5i/biMMD/K
	 iU/V5a/rV+u3ha+A1NyXAGf6sTwZppWkiFbqG1UoGgWBthi5sv0wPKIFc9tmotTGFZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=pzk8zWG4;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=Zf2OLqex;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Ya1XangU;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68830606A32C;
	Fri,  4 Dec 2026 17:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68830606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=pzk8zWG4;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=Zf2OLqex;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Ya1XangU
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EpIxD3021359;
	Fri, 4 Dec 2026 09:52:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=pfptdkimsnps; bh=dkAyCi5m
	FIaf707Pr55f6b0Su/K1MpefloSRz8QGiAs=; b=pzk8zWG42VJfc+9G61OmF1F0
	s5hhOtbGkwl03RXvYanthANwlUmd095N2flATQG4VAJMlZWMfrh4NeSpi20Vsh5b
	S4xYYcVBBqfQzl22f79CRX7wrbE2ATxE2N3NFigVQTNPfbIZG28BJXNKTz6zt5UV
	Y3q7AxmjhmQrgEjqM/+mPKtbcUULFB3IUxOkjzuRbra830oRaFbp/0fo2chSJgtG
	goSLvmkBhuLS90wy+te5y7PtBDYA45oN6BaCZWrUNzwK7qf9FxswZHIipF9fcLqi
	S60M+oyRQNbB/uXNLBdcyB6CVBnMrsD20D3cBa/eS3I7iEPaB7DNp9CZyDzjiQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jbq9ff67h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796406773; bh=dkAyCi5mFIaf707Pr55f6b0Su/K1MpefloSRz8QGiAs=;
	h=From:To:CC:Subject:Date:From;
	b=Zf2OLqexFFiZWcRnU9HLflGUUBw10aNqOq3zqYaa8GE8It0BOXPfRIPvUuaCpGgp7
	 Lz/mxIsO6SGCKVyCJQOlf8HLr9Dl918TFf3pTXg8kMRCyvGr4I0FAyczHMrkvxx9pL
	 vftiUINgJGj1CJn17Ok1F2QFh9gDDO0dUf7Md281cyEv6J/9IFX/NBAzuec3nosqWh
	 dht0dZEvdDji8liwSiBVJV1J1eTnoWtFYohwOP3pHMr3Pn92pfbXz2fp3T0IMFcevH
	 MByFQ4oFtjtHbZRoxf5QD9sUMN/6Uo92rw9tT7uwPH6nhfYTQp56JqntFtQThRuIY8
	 LnOzDXUi+4KOQ==
Received: from mailhost.synopsys.com (sv1-mailhost2.synopsys.com [10.205.2.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id C449740833;
	Fri,  4 Dec 2026 17:52:51 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay3.synopsys.com [10.4.161.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 27FC2A0385;
	Fri,  4 Dec 2026 17:52:51 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Ya1XangU;
	dkim-atps=neutral
Received: from DM2PR04CU003.outbound.protection.outlook.com (mail-dm2pr04cu00303.outbound.protection.outlook.com [40.93.13.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id D62E040682;
	Fri,  4 Dec 2026 17:52:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JG2HVBCQBurqEfY4+KaRVL+k3yLOzdg97uzUk/ABAaeVPU17B3yKEB2xvYIasIqCmyNYw36vzNQP7vJDXeSfd64fpItWSkxsI9ZXPdP/LiyW7M8HSdSAxrcrxfnzq8s3ug8P4cFEEHfHxigDkZv9nc7GGUd9N2ieDLaYiclekV40o348Oe10IVRL9RhMCdkqBKeyDyB4Ws+eKKPBORT2t0RL8FNm5yPRk2hB2sUPpTObTksmAZq2qnMMMLFEYaCbugBEWlgXtqGqbagRrjopTDsyffoXw+l9DMOTBsElwxCNlCGQc38yy+bzI1Au+ex67bzsFNK/uGnTWikmTEaUiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dkAyCi5mFIaf707Pr55f6b0Su/K1MpefloSRz8QGiAs=;
 b=CBVjHu16D7dflZBoKsAp8g26ujVTD16ephF1aDDg4CpJzh2f9YUVEMa8UsoAShhrn54vJgd4Z5O5FJ0rlbA+xZLk7ZLwruPsaPnuAWDXPG6z3fTc2qIxqX+4MQCPYWWi0gWxju6QHpRKgFP1tbTqJZ5QIhiAarMRc/Q4ZJcvOR5X8z7jTw2AHlXFWBG1lvK36lxqaHRDRd58on/XNhKvcVsp3cQ21FvN/tDO7I4g7ryXssnPYS5fGLopFJaPkw7Z627inDy0tZPEO0a7OrScuZJh9ELC++n1aFG9vdea+y1ArCwNs5B11wf9grE1kDhUfDuzmIiu+iicHSanfxbx5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dkAyCi5mFIaf707Pr55f6b0Su/K1MpefloSRz8QGiAs=;
 b=Ya1XangU/xoIBhPq2pF1/2AiMwKb16wzULbeGeU2oSp5IjDJ93qFwe5SE7+iDZrVpPZ0k5txS9bM6NxQgMCkBdgM6P4/33KDd1Dcl+5+kjTpvxVGdiRCPBj02H/k8jWjS2KqQR9/w+OmdI8r7SXPR+e9l9ZHriLS8Zsu/oF0v6c=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DS2PR12MB9749.namprd12.prod.outlook.com (2603:10b6:8:2b9::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 17:52:46 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 17:52:46 +0000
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
Subject: [PATCH v2 0/3] usb: dwc3: Let glue drivers override all dwc3
 properties
Thread-Topic: [PATCH v2 0/3] usb: dwc3: Let glue drivers override all dwc3
 properties
Thread-Index: AQHdhBhExno3RUVvakWtD36Isygilg==
Date: Fri, 4 Dec 2026 17:52:46 +0000
Message-ID: <cover.1796406074.git.Thinh.Nguyen@synopsys.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DS2PR12MB9749:EE_
x-ms-office365-filtering-correlation-id: 50f58170-b3c7-45b5-7f5f-08df522f677d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|38070700021|261021121427099003|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261022075727099003|261102123227099003|261021123027099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|11063799006|18002099003|6133799003|3023799007;
x-microsoft-antispam-message-info:
 QYPDyU0ZX/e316ZpWn1mYAHE/ZNjd1s2853EB16Njtkj9sm/FUjVPPTALr7ZkUc8pNL26waW26Cp5BWjNTLmb3RQ/u23/RzjsaX8gcpTpcT5Zgh6yRWXX9bsZAGEULIfcw/9LYNyWTwm418YhtpEkaajPsm2/Ap6pbHRajylCovzMY2/v6bgnrHUMb6I4rNz6peUq+/ca7BAJn/4MrV56/zznsHfDhufnbknSBiDFCLECEi3OfAvCozg12KXxffj/hQsAZVrRwtY9AGTzFM3Ie7E96uGOrWSS4NWtwfTgDmzod6s4kxtRHOqIaoMrALGWpbrN6bVbP57831axSOZ1ZV2+2Uv96xY0id2qfZoESQaZ6wRKd7EPMXKrObG8EP2XtQjggKSqqLeLv/kp2b1OsBRYTn1RdcDGjzy6Fj95sqZwjf6sXP6gEc3xTfQEki7MAGI8hBg4iUw2G+9SvpamchYKsQtVAFfwDLC0rf7EkC2xRj0Zt1U51oMhEUHldbDnuM5Ca7BGoqB3Kzkf0AwM6njmjM8lM8dyknxtty+SBJB3gh47jrO6DiMEtW9FIrh9lm5drir/NfxMQfTPaTcdF6tkcwVLk7NdrEr9gIToCQNnBAz/ZS8Oh3i8m8FGrjMeB/UExKRFEiKEg1X7Xax4R+YGGhpu8Dn3jn9LZ9xchk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(38070700021)(261021121427099003)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261022075727099003)(261102123227099003)(261021123027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(11063799006)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YlpTNkZ3TGFPZHpXZkNQc0tXWDVYbUxIMFp2V3V4L1dhV09QZ0hWUVpNT21v?=
 =?utf-8?B?NkhSL2U2RHNZQmZCcmV6UndBTHBDYnMrVzNUMzRZTFozZ2pXNzFvMm0rRWJr?=
 =?utf-8?B?QlArMWxpcXA4Z3REUy9LUlRndnRrUXBSQXBaNWNUMmZEVW13dDhta0pQUjd3?=
 =?utf-8?B?STBnL2lQV0wxZXU0Yjc5UmplQ2tlaDR5Y09BRnhpVVpwd25PMHFBK09vK01K?=
 =?utf-8?B?OWdOMC94bUVqbXZXdXE5MjE1ZWo2ZEsvTkVOQWRUSHpzcGErZmEvTVR1cXRN?=
 =?utf-8?B?bmJqalNkZndoV1ZHQUoyY29FVWJRNi9DUHRlNEdxNXFtaWFnclFlR01OSkNY?=
 =?utf-8?B?cVpZSVkxUURCUGJSeVhzS01Fc2xxUTV2bUJ1SXh4NERnV2hwRk9ZekcxRFUw?=
 =?utf-8?B?M01vS3M2VTlvMmUwRU9LQWZZMGp6YzNyeURkakxpT3o3Qk40cXc1ZjQ5Zlhk?=
 =?utf-8?B?Vmx5R2lyMk1pSVpyR1BhUEsrRC9WSUcyeEQ5L0ZzcCtPbHdkOFZBR1o3RzFs?=
 =?utf-8?B?SUl4cWVuTWRHNkhpekE1aHh0RTBTK0t5RzJRUlUxVHFFaDQ1eEdsOTJtUlor?=
 =?utf-8?B?d2pDZlZGbWs0MTF4VkJEaDlGc1N6TjkvckVUeHhlbCtzODdjczBBdE53T2F6?=
 =?utf-8?B?YVJKazNYamp1b1MrWmduWUhDdEFzOVhmK0pDb1BvQzdoWVlPbFcxK3NQcFZu?=
 =?utf-8?B?WVdEak9JWGd3VFYvV0xoaUZOR0t6UjVaUW9FNjBCcUtBcWFRa01DYUgzZUMz?=
 =?utf-8?B?VHlqaFIrTis5QkFMbmY1OVdhMitLNTNJOVBkajVJRHMzMllnY2lGZ1FsTUlk?=
 =?utf-8?B?NERVZ1EyWWtBWWpJM3ptRWl6MWNkaE9id05EUTNzUG1QWGxKaHBYV3NxQ25q?=
 =?utf-8?B?NC9yamNOL0xKTExvaGliTEhMS1ZkSjh2UXN4NHFqakwwTUpmb1dtVFVsR1E0?=
 =?utf-8?B?bW1wZVhZT0xPNWdJam1YbHZRSTFvQm14Sjl1L0p1UWU5aXdnbUFMd0tRSmNX?=
 =?utf-8?B?R29NYUQwKy9TWUtXM0xTdUlYTVAya05halRiYms2OUxPQWVJYmgyOVlMMC9j?=
 =?utf-8?B?aFgyL3hMb2tjNGZqbnRqNldjU1B2WUhVd0x0QW12Y2NuL3AraVRidkt5enIy?=
 =?utf-8?B?aW96KzRaVEQ4bzA3RnRZbkN4cjJqeFFDa2t1bWdQdSszak91RUt1VFN4Y0xh?=
 =?utf-8?B?d3BqV1hVLzU4aitzenRSWm5YNGNWTXdTcXpwMERSUkdMSUE3aUFsd1FGZFJO?=
 =?utf-8?B?UlJXVXE1MTllTzFsRWxYNEpadmd2NFZXdUhyWHpFcnhIU0NHR3NlaVAxSGZK?=
 =?utf-8?B?ZjdvVFdNNUphN3BwQ2dzdjhZTGl5YmVUTUpuUGVMUXJIdzBJTXk5ejRuYnE4?=
 =?utf-8?B?L0dIOTlLUlltazBVRGNwQ25IQ2RCL3VQakw0Z3EwUkNZczNMQUlBNjZCV3gx?=
 =?utf-8?B?OEdkL2VGRlhxdTRpbS9IemM3b2JEZ3RvM1hJcnMvTUlmMnU4TEM0aEU2UjFl?=
 =?utf-8?B?VWFybnBKSUhRM0xsc1d6TU9QS09KcWZrWEMvaUZac0FQMnBkejB2VmlOZFRI?=
 =?utf-8?B?RnlGVWFRYjlmbm1INjlUTHZ4Y3JtanphNzU1WC9oZ2lnTnZJYnl3U3VOWGZI?=
 =?utf-8?B?a2tsM2xUb2xsSU13Uk55eERyVFMzRmRDZFp2blVkRzJpWVozajBNbkhsZGFC?=
 =?utf-8?B?Tm1PSWNwQm5pWVVZWnlUbUxqekhEbUNJQytYU2pNRCtKWkpzQnNxK3U2Zmtp?=
 =?utf-8?B?bjlFcTJ1R2RJSWNmcENodDNLYnRHYlZoU3IxUGtlNklxdXZaKzFUN2tZOVhq?=
 =?utf-8?B?aVBkTCtlR2h3OWFMblNKa1BxT0tKQWdsUEZMMGkvQlpnTmdoRGxmT21MN0N0?=
 =?utf-8?B?akFMeVRJbitYTTV2eFVDMzE2bDZjNWl0VmNCMnhqNFlGL1Nva3hlemdVQnZH?=
 =?utf-8?B?NE9RSTA2cnpnbDc5NXFhZy9heEYvS3c3OVpyWGMvY0ZrY2VkdXNzYWtqZlhZ?=
 =?utf-8?B?bUREU005WCtuanVZc2U0VFJvWURkU1ZQYXRvVTMrM1NUZmtSM2lpVHI3NWZ2?=
 =?utf-8?B?OFZTRnAybkJJLzhKYWVRTlZpc0NMczR6VklsSERqSE9BWUpaQ1I0eUxyNE9k?=
 =?utf-8?B?RlluRytIcExvY3hvZ0lxbHFuTzB3cThkbDJPRlBKL25Ra3QvYzFCWHI2VytZ?=
 =?utf-8?B?OXRNTTBqU1AzKytyNXZlOURtejB6ZmJmbmFVcW4xUWpndkhnb2djR2kycUVG?=
 =?utf-8?B?b01tL09DNnJHaXZHU1JDb1RWNCtjRm14L0pGdjZobVFSNk96OVZZaHlmMWxo?=
 =?utf-8?B?MzBsaWFZZHRhSDRzWTZJYlNmZ2U5SjdselB5NlFGdDVPRWUwM0U5QT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A2B90117261F2041B12E424F59BC0E58@namprd12.prod.outlook.com>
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
	c0dAcAym+518xc9gYrJOM6TfeXA9LT3f4Y3G+n9YRhDAdjxdR5+6Trlh3cKDVNFZUC1xCQJtirCFrXJlRH4KnukFhAcTSq0G5dJTczbKhyNPVkxeyqRGJqaHDLw+YxT3Cu+vOv/YOBb5aFX8+RSyttyKSSbv/0kiUop3RvrRX7kHuDRbYVwP1OSgay8hO/urqRZGEI36uVZaAIjFdbe3hJkrPp+2hxn+JjFhlWgICb697mJZHgWzGTWvFW5JFfOUPwwHj0z9hwzAOkSBK33hdsFvHaifRgKUl24vQrQPxnCcrjUV3Avd6yK8UnpZtCTW9GEJqBoSeq1A2meBYomdQA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	DHgBdxpRnMX65NjOHBIn6QEGs2tMwlCCiDH8Y0JvEN7Iryi1sfVsSQrMCGYfkWlhcL3UdPeq0WkgtampRjdGIKW8AJxozorFVYfsgVREn3vm5+3YQ9UxnZS/VnuecYIQndTAEcw0PIRVsp9ULHFEcYdvptW8+0MvXCn+vUiZzSqMv374lnRz0q+4s9YGRQWeDJWAAgeoZg6Ho8//GxRfHa0wQsvI0PiRL39vPVdWspDG+eIgn+FRYGfjrPLAcRls0jTwGcziNb7jeAnm7vuHLRrFZ1in5+3Qz0zsBhoAhen3E/LJnQslSPgGf9EJ1MMUC6emFftnZ8Eplba1U4QVOo9/AZQhVfM6NMIfNfDXk+g597HVzY2rANvfiqddvqKc9pO4h+HkyJoTRf9Qy2vz4vcgJ52AkjLg0HzwU9/g8nXGfkO7XGzABWiESibEjlOIkLRr51yAyimwiDmp14Bl1J2r1tZ4lOQMphjM7wMec4bxUMglD0DD83MnMnfQc7V8NXXJfMKoi0r4lq5ipEeQm7ieOJK2c6AhbLcSlClAcKdnaeRSraIWddO67Laigi4mDuUOktzzQRotmMJkyfXMcxkH4OdIwkTwJ5m48BYD6sBbJ3HV221Un7aThrv8XMRT8r1L1K8C7Qv5Czn+GWwjIQ==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50f58170-b3c7-45b5-7f5f-08df522f677d
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 17:52:46.2962
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QZyHsjq99J1RSRnzrCqBVjqi7ApdxpJtsUC31yn12JOIZlnD2dh0uaGNVoedEDD7PqIBI2d/5iGpcK4ejg8GXw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9749
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MSBTYWx0ZWRfXzNA27LbL8/9v
 llM82m1r1QUAsR8ThN+oUyH/2b5aMbGdRUuiclvuWWIMAyoF/AZ2BE+XYB1qBQDyMtUNwoLPoK0
 A+PcrLsZozpsaxEPv52zNDFOfvpnh4nikAj9eP7vHM7NWJLNdOZBpbTlq25zNPlvav4G5w7qxtW
 6B9arlJfC3oT2D0HyY9BOjpCCcBqOY82agQ+WKH3Ccx+k4POA+LkewRe8RdrGWH9D/qaHM/5FEd
 FGxyuPNLAtVzkBSA3OO3U2azcy+MAKbqWj+PpMt98Ckfqghj9R/zEBEyHxreIXL0zmqwd9+qx0L
 B9w86gNR3noJ8KW3QVjrp0LxkYQK2Z0hqkIebyjp5briB0Ez0ck8DmDTy+b4+ApWlA6jOfGaMBG
 QvjjSQVLjjRmv2ghWdQMOE1E4YRF9BbMDWsLcDKcTIxrMroQlb3oPvWIPVACDpar4JPM5HFzwOx
 8lbYrZqKZ+IF7dMNSjA==
X-Authority-Analysis: v=2.4 cv=ErJHPicA c=1 sm=1 tr=0 ts=6b12fdf5 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=VwQbUJbxAAAA:8 a=jIQo8A4GAAAA:8 a=sZtPwr-jmdmqxmgVbE4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: dXvcN3CxLADoJgY-CAUeafbybUZT1o3e
X-Proofpoint-ORIG-GUID: dXvcN3CxLADoJgY-CAUeafbybUZT1o3e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MSBTYWx0ZWRfX75AdwEMvnX0n
 YKKWOYjkxyOPC9/z9Br5/9Qy+GnKTvP1zY/IpgBAGU9axfNCru1aSwI77rGPW+hwcjyS1lXnVFp
 CNReyS7+V4lJcuAQhHaDr+W6zSM18Jc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 adultscore=0 malwarescore=0
 impostorscore=0 spamscore=0 clxscore=1011 suspectscore=0 priorityscore=1501
 bulkscore=0 phishscore=0 lowpriorityscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040071

c3RydWN0IGR3YzNfcHJvcGVydGllcyBkdXBsaWNhdGVzIGZpZWxkcyBvZiBzdHJ1Y3QgZHdjMywg
YW5kIGdsdWUNCmRyaXZlcnMgY2FuIG9ubHkgc2V0IHR3byBvZiB0aGVtLiBEZWZpbmUgaXQgZnJv
bSBzdHJ1Y3QgZHdjMyB3aXRoDQpzdHJ1Y3RfZ3JvdXBfdGFnZ2VkKCkgYW5kIHJlcGxhY2UgdGhl
IHByb3BlcnRpZXMgdmFsdWUgaW4gc3RydWN0DQpkd2MzX3Byb2JlX2RhdGEgd2l0aCBhIGZpeHVw
X3Byb3BlcnRpZXMoKSBob29rLiBUaGUgaG9vayBydW5zIGFmdGVyIHRoZQ0KRFQgcHJvcGVydGll
cyBhcmUgcmVhZCwgc28gZ2x1ZSBkcml2ZXJzIGNhbiBzZXQgcHJvcGVydGllcyB0aGF0IERUIGRv
ZXMNCm5vdCBwcm92aWRlLCBvciBvdmVycmlkZSBEVCB2YWx1ZXMuDQoNCkkgdXNlZCBBSSB0b29s
cyB0byBoZWxwIHJldmlldyB0aGUgY29kZSBhbmQgcG9saXNoIHRoZSBjb21taXQgbWVzc2FnZXMu
DQoNCkNoYW5nZXMgaW4gdjI6DQogLSBBZGQgc2tpcF9waHlfaW5pdCB0byB0aGUgcHJvcGVydHkg
Z3JvdXAgYW5kIGNvbnZlcnQgZHdjMy1xY29tIHRvDQogICB0aGUgZml4dXBfcHJvcGVydGllcygp
IGhvb2sgYWZ0ZXIgcmViYXNlDQogLSBGaXggZGVsX3AxcDJwM19xdWlyayB3aGl0ZXNwYWNlIChY
dSBZYW5nKQ0KIC0gQ29sbGVjdCB0YWdzDQoNCnYxOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9s
aW51eC11c2IvY292ZXIuMTc5NTU1OTQwNS5naXQuVGhpbmguTmd1eWVuQHN5bm9wc3lzLmNvbS8N
Cg0KDQpUaGluaCBOZ3V5ZW4gKDMpOg0KICB1c2I6IGR3YzM6IEdyb3VwIGdsdWUtb3ZlcnJpZGFi
bGUgcHJvcGVydGllcyBpbiBzdHJ1Y3QgZHdjMw0KICB1c2I6IGR3YzM6IE1vdmUgc3lzZGV2IHNl
bGVjdGlvbiBhbmQgY2xhbXAgb3V0IG9mIGR3YzNfZ2V0X3Byb3BlcnRpZXMoKQ0KICB1c2I6IGR3
YzM6IEFsbG93IGdsdWUgZHJpdmVycyB0byBvdmVycmlkZSBhbGwgZHdjM19wcm9wZXJ0aWVzDQoN
CiBkcml2ZXJzL3VzYi9kd2MzL2NvcmUuYyAgICAgICAgICAgICAgfCAgNDAgKysrLS0tLQ0KIGRy
aXZlcnMvdXNiL2R3YzMvY29yZS5oICAgICAgICAgICAgICB8IDE2NiArKysrKysrKysrKysrKy0t
LS0tLS0tLS0tLS0NCiBkcml2ZXJzL3VzYi9kd2MzL2R3YzMtYXBwbGUuYyAgICAgICAgfCAgIDEg
LQ0KIGRyaXZlcnMvdXNiL2R3YzMvZHdjMy1nZW5lcmljLXBsYXQuYyB8ICAxOSArLS0NCiBkcml2
ZXJzL3VzYi9kd2MzL2R3YzMtZ29vZ2xlLmMgICAgICAgfCAgIDEgLQ0KIGRyaXZlcnMvdXNiL2R3
YzMvZHdjMy1pbXguYyAgICAgICAgICB8ICAgOSArLQ0KIGRyaXZlcnMvdXNiL2R3YzMvZHdjMy1x
Y29tLmMgICAgICAgICB8ICAgOSArLQ0KIGRyaXZlcnMvdXNiL2R3YzMvZ2x1ZS5oICAgICAgICAg
ICAgICB8ICAyMyArLS0tDQogOCBmaWxlcyBjaGFuZ2VkLCAxMjkgaW5zZXJ0aW9ucygrKSwgMTM5
IGRlbGV0aW9ucygtKQ0KDQoNCmJhc2UtY29tbWl0OiBkNmVkMmMzYzViYjYwZGMxNzNiMmVkZjM4
MDQ0Njk1YjZhZWZlZGQyDQotLSANCjIuNTMuMA0K
