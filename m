Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797041519;
	b=Y6LpjUtrloK08uzJAK5hhe6gxxFPLhBMmeAQibZ/+KhiImc4XYNxy2KUUPqPGnTcmdpk
	 YK3vnzG9a6ulwjG3IurTpt41fMn2nD8xUeD2SUJu/fAuYpvqteibt8OCVGbv5Zhj+oLRm
	 cfAEwRd+xxjloM142pL6ECKzK0FVVR2fdsRX6KgHB7qfl7GO9mdJx81cXAXWFnvHEuOa/
	 QNbBvlTFacAeXqhhV4gAg9gz4MQ35+XJIPJ0Nun5WWDnvVg+IaO7Rz2xrvrJbEZRC8Xa+
	 OJBFx6Q+pLQE0OJu20LJokv/Xr6egmPJt4Gk2SU8m5yHTD157QrGsoOCuzOMgZYmuxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041519;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iBbSMkhaO3NgwNCivUGIqjT52I64qDObW8sFlgo9kI8=;
	b=KaVooQIe5iEOWlYQdTceKVnaPJprypIU7MyFBDbhyCp6BJT4U2Seid041PxS5Jit5cT4
	 pTpbteelJBNlUWy9S8HC2oCSMRDmOUpSO1gFqF//Fd10ESdxHwfXFkRqIP5E0H2bczArR
	 TzMA2eK18MakkayNHohe7emM0d94q21FMSWUy9IXdD6pGkfOjA7cYGTpxesZNbmhj82m+
	 NrsknbFv1D6Zy7aAjMnuHkOB8ReaiVmQiRirWKF/BUIiEXwL51LCtEmvp7ho+NJaTcVSK
	 V769EcQXy9FTQpb0p/0pvURr+1ghFIBLLMCRiPhZg1O8KHE3GcrRanbUsvjaGTwMTLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=lv1xIcC7;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=k7GtFaD9;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=EznfOdM8;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BDD606A31A;
	Sat, 12 Dec 2026 02:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BDD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=lv1xIcC7;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=k7GtFaD9;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=EznfOdM8
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC1UAo02099719;
	Fri, 11 Dec 2026 18:10:49 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=pfptdkimsnps; bh=iBbSMkha
	O3NgwNCivUGIqjT52I64qDObW8sFlgo9kI8=; b=lv1xIcC7+Po5IIfr/LAkYju/
	AHXC0vSeY21oD1/74KQUBoGgngaSvP/Tj2/lMkhyQJAg2p52/FuBCRFqp+QfB9uS
	O2zlYuZEhvku/S9YSn0t5V84GdajkqkNRKKGaGfQvtMBjVFrMTjEsX1pUNEachrw
	Ir3zOE7Fiff9Z6FZsfvMnJ2OdAOMoT7giPLFPnxxhm4N2nJzIUei6EkjV8LXDwC+
	ZiAVs/X/MAbU9RAIeIz/KVKdbpc1TSLqz2YD2AMA/Elwl3git55P3T1K6goOZ4m0
	pHd/uDgNlbbjIXo7dofyfRub9ikJgXu/FHjdvoh+fX2BYGEOahxKRCi2q+g3iA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jg4xvpy03-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797041448; bh=iBbSMkhaO3NgwNCivUGIqjT52I64qDObW8sFlgo9kI8=;
	h=From:To:CC:Subject:Date:From;
	b=k7GtFaD9gtvyGYYdu48x1qsLPdqmpoZCycgsUgDqKBYW7ObbiXIf2wn/4cWp77+9R
	 2Oc6mjkJJt3QKgEIPiGV9eZ53TLnewwD3CwLCP1zDvLPFsSzXnMQ2HS85hlHB1ArCu
	 Xe77HAJjWuZ/d3xfHqeZeSuvaf3RhTNBZsDMKof4k7HoOGVMhgTfRACtSfWbTx4zWV
	 12Xp/XUvKB/l7f8r2d/5SJwqUEXR+zlb0OAXOBr4b1tKG8etb4HwlxLKJdXFnfVhZ0
	 M4rJL+BUklDTK/qosY/e3HuPr+anbit05V4Xovmlx2hqjUlpIS8ET336Oco5LoorKj
	 OnZGNldfRCB5Q==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id DB66240235;
	Sat, 12 Dec 2026 02:10:45 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay3.synopsys.com [10.202.1.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 6F795A0079;
	Sat, 12 Dec 2026 02:10:44 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=EznfOdM8;
	dkim-atps=neutral
Received: from DM5PR08CU004.outbound.protection.outlook.com (mail-dm5pr08cu00400.outbound.protection.outlook.com [40.93.13.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 45FFA401ED;
	Sat, 12 Dec 2026 02:10:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JHXfuPvyyoDTOeVPRLt6WShnX560dBXNu77t9sMLfH1K0/jNykCNrREUNRqsq7ejPByEwZ77b2c4fZgvq31f/czVd8OuPNQhTKRGLwoAGHCHuTs9PSPOPpN2nCVxNv/ub3iLuRCARkF4abXqDxnnvt2tb+D0FiTADN1Pj7/GB1ga5xSbedXZp40MUCujtRipzRw1S9e7sxksJ+ciecrT8+00eLdwyqQy+4P8yInn9mmcuOdrl+xIK9C6yGaS3DKbjOzGbUc2q2UnKr7P5rg2d6YNk8fu1Iop63G/HyAoHfTe1Vbp8K4DDx/2eoVnxtTnnzAtfPLaJdy3nhRbP1d+Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iBbSMkhaO3NgwNCivUGIqjT52I64qDObW8sFlgo9kI8=;
 b=h4D83b1VMlnHZEpnRaEr/5iZ23A52iwh2/t68ErPJ4uZkPN03y7JCi04V8StFxYxZNjFqtbqbKIjPIYLnzxZbVEAq6R0t9y2PVG3EylSrap2Dz8a+DtMmnbXQhIWOc/7bgmRZfb0rIbDndRVJHQ8jgf/3hKZTcdZnquttt3/gGD48azMTCK1vi0H50jEUst5XsEd1LzVJ0j/I+wWGzGREVZ1/x2Yfbjna4uHfry2qAzGSCGQyB1s2Lj0DSD1NSJf96xoumGwWszbLfS0gQufE/W7btaZ8b7Ar2y64LNypooZXsHRhIo//I7tAisp4RmU55lNG0j2YNDPhD+oGvasqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iBbSMkhaO3NgwNCivUGIqjT52I64qDObW8sFlgo9kI8=;
 b=EznfOdM8fn3hRJkjl/XtqUkrkD+SXvQ6zHexSkS1I7P5vki8vBEzTMLm5yHSTDlvgybGiBzrJwx1uKqLe0AOmxVnL11MXHwRtUhxpQXBxo6ZRIM7PypzG4LBfhJCGlbAGEyHNN1EdlauPH/0Co1YhdpbyqZN/XuT5MoZB4PdN8A=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by CH3PR12MB8483.namprd12.prod.outlook.com (2603:10b6:610:15c::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sat, 12 Dec
 2026 02:10:37 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 02:10:36 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Frank Li <Frank.Li@nxp.com>,
        Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
        Peter Griffin <peter.griffin@linaro.org>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Heiko Stuebner <heiko@sntech.de>
CC: Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "linux-samsung-soc@vger.kernel.org" <linux-samsung-soc@vger.kernel.org>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        =?utf-8?B?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Neal Gompa <neal@gompa.dev>, Xu Yang <xu.yang_2@nxp.com>,
        "asahi@lists.linux.dev" <asahi@lists.linux.dev>,
        "imx@lists.linux.dev" <imx@lists.linux.dev>,
        Fabio Estevam <festevam@gmail.com>
Subject: [PATCH v3] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Thread-Topic: [PATCH v3] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Thread-Index: AQHdid36sTcQ9onA7EOzVD8c+THuVQ==
Date: Sat, 12 Dec 2026 02:10:36 +0000
Message-ID:
 <a032dea1c7ffd863af1480c763466f8b127f830c.1797040684.git.Thinh.Nguyen@synopsys.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|CH3PR12MB8483:EE_
x-ms-office365-filtering-correlation-id: 4578ffee-742e-40d4-209d-08df57f51c96
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|56012099006|11063799006|6133799003|3023799007|38070700021|10067099003|18002099003|261028144727099003|260925021311599003|260925021911599003|260925022911599003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261102123227099003|261021123027099003;
x-microsoft-antispam-message-info:
 h9YCIapTU3hWeXuMRMVjWmN/kwXoChXRK+TPC/ys0/EJsO1dKF6GYNmHX2bNaB6lcaTc6akKpcpo9tbtAjwZdthGsOC3qXu+dSKbVs/oULPIzMRJQvzNyCR6tr+fS9kN0BIk4N9WcerFFuI6OhnECWeTELk/tmEJjchd8bKB3unBzolp79b68sYuE5jv4rRVfseJFatGVgCQkOsH6oZd+4mtdghmdpIDuqOwsMJJVxO8d962pwgjVAmhVZySk7oteZtHf75Q1XJKVyVUlrwTeDlx8yEjDzRz7OI+uuIGt4bMD/WdOkOA1QGowEPWtASdGJ1wAjtcc66gen/dfMo+pr32hSaRl4AM5ajwJiBuNUydTyDP/7/H+PVoAwhrXYptX3JDt1vZDFHI1woo4rf5t5nKtkLQ+4jZqcGXFUsxZI4A8N2ZSOid2WwnYo6myYkHy57F6J1ioptYAzdm3PrUHKB7m5bW25p2yfvAeZDcf/8/tQgeGU1akwb0TwkHcAFyaoR1l7R2QA6oSh1ZBrhIjibVp8bp40g4UArRdFS+9WLDttqTFIWjJmzz/QACmy5+R+th/7o8X5vc9HYxMj5NiNP1NmDbH6ynX55QOa4BlJH1TBzG/AFQV25UeRFTFJSOrsTWtc2s+bF7IQelzLnev1Smsfkt8nTnw7K2jjpcZTA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(56012099006)(11063799006)(6133799003)(3023799007)(38070700021)(10067099003)(18002099003)(261028144727099003)(260925021311599003)(260925021911599003)(260925022911599003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eXlNOHBrM09uakMxWEZQRGVBaDNNOW96Vmp4T0xzRVRLMjFOZ2ozTVJRaFNK?=
 =?utf-8?B?KzN5K3lHQWhTcXB3U00rRkFZT0Fnd1Q2WnBPaWFjTm5BTlBCOFQxMGVRckZy?=
 =?utf-8?B?TXhQM0RMdk04QWJiTmh2U1ZpK0Z1QkYxTlExZGZpbitISkw1aUlyMXlWNDNI?=
 =?utf-8?B?L3Rla1l1Q2ZNSGEyd1ZBNm9ERUxTbW5QUFh3dlE2Wk16ZFAyNXJDUUdtSXlD?=
 =?utf-8?B?Qm5GeTdmVU1iMENLTjFqUnVUVUxCMmUxRUV0TktHc3VtMHNGYlo5cU1Vek5w?=
 =?utf-8?B?QmF3K1QwODcrQlN6cE1WU2Jjcml6YU9GUVBpcGF6b0dZQVhNR1pvQXQ3OGFN?=
 =?utf-8?B?RnBmcDBXMVUxeVlEYkV1eUgwWmVjc2dZUGxoem03MlpPNFhNZFNIeEdOZTdh?=
 =?utf-8?B?dWlvbkxDTnpaUWNrR2ZkNnlSbm5rdUZoOXRSa0lpc1c1VHY2eGF6UnFiNnRm?=
 =?utf-8?B?RFZaZS9yVCtsREo2NDdCdmwrbHFiaXpBL0dEN3pyY3lxR2dmSkdpYmR3ZkVI?=
 =?utf-8?B?ZkxlOE5NSEVnZ1FqMUxyaWE4VytDY0p5YUp3VGVKMzBpbDlBVml6RVlicU94?=
 =?utf-8?B?c3MrZG1XMU50bnVyekdNZGg1MXFKOHJEUXRRbkN0cy9KcThVeTNPbWp2UEx0?=
 =?utf-8?B?NXlEZGF6cElmc2F6MUZsejVXUWNkNGMzMlhMdk5lQkhjMDJTTmRGOHplSjFQ?=
 =?utf-8?B?dXUrMG5HUG1BTnhLVlBuY2RNQ2R6dWtSbjE3aEQwTFo4MEI5SjB5TjFEZzNR?=
 =?utf-8?B?dmtKN3MxQ2VwczZUR2s4Q3NCMHplQ1NCRXp5SWxTazdmZ0lBRFF6SzB2MjBV?=
 =?utf-8?B?TGR5dE9HTGhXRk9TSVhBb2d3NEF5WFgvamx5S0ZJTG04VkQrbklSY3V0R2Vm?=
 =?utf-8?B?aVZKM29uSEV5SDNSdWxvMXJ1SG1vaFFTNmhQb1lLTnBxWUJIZHNZb1pMSmNi?=
 =?utf-8?B?NW9FdFU5Y09rNXZOZFBUakx1bFRIcEpKOEpyaEh3T2VVODBxcGRVT0dXMCsz?=
 =?utf-8?B?TVc3eGNYOHRTTU02dFhydlFlUlkzeVMzSE5RK0VDT1B5SGZEeFdDbFFlSnMr?=
 =?utf-8?B?RWFGRENVYUxYNEFwbTVwRjJSc240WjVjVnhKZWJVWUdhSndyd291TTl2SmtW?=
 =?utf-8?B?akx3R3JWWFU5d3N2LzlKcUMxMU5sNm80RVZza2VNSkJWNm9ITytFU3IwN2hh?=
 =?utf-8?B?cnZybTIvNTBPLzgrZ0lVKzVWRjM4T3J3KzJPM29UanVWbVdmU2ZYNHdnVkUz?=
 =?utf-8?B?YjJhbDJ1dUYwdWVQNmd2bHM5RGxabktCbEFGQUl6c0ZTYldxM0N0dkt5MG5D?=
 =?utf-8?B?TFg3cCt1b1ppYmFqWno5TS9jM2x0Nk5pYmxBU3FLcVA4QnFDMGZJVisrQjF1?=
 =?utf-8?B?cEVEYnBtSEdSVE44V3QzUDFtYUdqclkveUlZRTA5dzhIY0RUZVQ2WHhNUWM2?=
 =?utf-8?B?eU1TdkdHeWsrVlhyV1ZGeG1VczRkVXJ4ay9WV2cycE9qZFpGNEZRcmJJUERK?=
 =?utf-8?B?N2xMc1FSK1ZOei9RWWxsbDFMUjEvRGRvZVlHS2hSUWxuYjVhbVFEamhhYkFy?=
 =?utf-8?B?ZGZ4RzRMSStwaTYvV0NWK1NJOEdmK1ZVR285QkNYanJBdTA1M3ZCZTJhdHcv?=
 =?utf-8?B?YW14SGFYbWhqYmRWM3h6aGtOK0VTOU15RzBWemFLaWxDeWRWNDA2WGQ0b25J?=
 =?utf-8?B?MS9lYUlLOE9sOWZwbWJ3eGN0K0FzRUt1aUs5YTYrVzdrUGJndjhYbXp4NUpL?=
 =?utf-8?B?REhxeDRZaDRWVDEyYzg3WWFtMEVZRy9YcHFuZXVBNndMLzJzK1phNnNMcnND?=
 =?utf-8?B?WnFMVEJXVXpNRmxMVnRhTHo1YlVFZkd4WE9pK2xIZDU2K1hhQVZNL0crWk9G?=
 =?utf-8?B?Zjh0Y0xLUjJkanFPeDlPdWtuaTNobmVncEsxR0lqbTZQNkR4cEV6RzkwdUhE?=
 =?utf-8?B?bE5SdVNQbHBVbWRXWEFvMWZHZ2JxQlBkL1gvU1o4VWp1bS9LR2dsTVNmeUF6?=
 =?utf-8?B?eVhvb0N3ZE1hWmNlRTZObHZkaS9Kb2RDZStwMmRxVUp0aGVLN1B2Q1hjQkE0?=
 =?utf-8?B?RUhraTJmK01UbzdBUzYwdm1hMXR4RDhzcThHcElGNTJWVjNVN08yNXQ1cm56?=
 =?utf-8?B?S0pOcEE4MExhbnd3K2RreisvWHREZFFUTzlLT3pIZDRHOGNBVUxUNkw0QWVH?=
 =?utf-8?B?WTRYcERvOEhISGZNaUZEbmMxTmRadDJ0K29ZRFJuL0tSOXBLQnA3ZkhIZGQ2?=
 =?utf-8?B?SitVRERabm5tdDQvZG9UUmNRMEo1UWV3enVoQVZSS3VMTWpoaXZveGhxc0ww?=
 =?utf-8?B?bU5FSDRwbmtaRlpTL0NETUFLQkt2TkpMOW1YYU50M2srNTRESXZrdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <4C70AC0EF34B1B4AA2BBF5CEF7F2C9AB@namprd12.prod.outlook.com>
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
	IAnwu1jb/32MY3pRuZHsvmMDrbOPVK9iESpeT+I6eOicehBKxtD7jF68H6kwBMGnbb4uG2sSVJQyhKlvC+wCm/4mXmzJPFGRXcRyvxYvQP2KwPQUao0yh6g13O8mY8VYKy46klv/d6zlu4wTpGyVljM+PU0vRm73HovbK7R/EEVrXn0w0BDLaS5fcezSeWC5/bL0PaQm6brsY7Wcvf6a54pwwfFEu5uMTgVXrLmUflTYqb3srGtmWc6BPGczkSaHiThOZHQT6pANQFHX+MJs5ObBLQZCFNpO6ZV6QEIOvfgZk7xiM2hyntZ1dPtTzu2E2Un5Af4nd4+C91EwgWovCQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	yL9ISTBJVQ3HBbHKPebKQN8zTN/K0p5uehCbQm4OeMG4c2T6ufLLPt8V2sUPRaZooCCw5iXE5Vus86dLdmbybqTynAeBQg5lECqGEiD16TiXcyGzeG6vweOrlxz/xP4NMnhud58qumJEUwRvLYF+rtoll4BBr9FloLR50sFkPqHUpzJWp8PMarM8ZhRx0trg3eR/71Bxs+ve+t3RHGjHTSoIhwyTYla9tKlPOiyBsqOMPCzsbpA6Y62vBaAyDnM63ExS34wmyTWvhSbLweYL5tHN+1GnubgrKlTWgQ2i9y692/+pytCO9XNcTAWGLlbxMr52NfxrYmbTBifB9X9YNDjxEaa83QI4qYWINEy+idLtAXkWz9KU/JOj+dI3AtndhSsHt4BiGPN7cmskcxjtuow1Y8vUxDuDDQj1tYZbtQuHNkvvNGxogXWBWocqAevyyDyaIG+4PZV3tzM1GFQuF3sWdn3+S5n4QyUt3JR1lmdzg8YkzAQTRCGpe9mAWsOvSZq9eyZnWiuK9T3nhsWVvfpdRfLeaMx7AdN9uV1XdnQIAkMWlVRqzJ/jtkvPKf7zxR5QOOr5bC9TtjgWn4cCD3Izr3jwsP49tBAFQb4OVYbCE6Mq019OUqfD0xQCmh3lRdwusbNDh/UvWVStliYaeA==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4578ffee-742e-40d4-209d-08df57f51c96
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 02:10:36.7969
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8yaOWvVDsV7+HCs5X2b4jsnSmhHpWIA08UoO6PiwYhCnT5vsGBj4opICwJecyefVx8wxX+G066QxTNKmMhRQ1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8483
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAwOCBTYWx0ZWRfX7ff0+fIsaqFf
 BFEnLJEIOjfd8D+V1heGtcvdaRBWpTXmazTw4GiV79j/Fn1pDa0Kw9xo6ok0Ffc603VwChchdtA
 iU5PXQl9ciXcDJADttosmwkqfbjESxVsaly7c5pg6+o451jK2KLyRlnafoIApwDGUgpYq3cE7Q9
 LUs5xh5rmDpYLni1aYyvA3CzjZOPy0b84Bqbus23FX2LJYJ+BXoEm4gYkPYUfpeeMqKVsNHQcpy
 feFBAoXf22JUx4dXYjO4hk8yinGMKlmb9VaOQkVeEiniJAbLgOOv6FiaAbWGNZmckMmnbce9kdv
 mP89RsgIWvJRwq9ULt3MkT5mjwIuz85dXXet7Gjy1EHH1abp2kgnlcWBD/FVjRBvDJHS82SUbZx
 08WDfPIfhF61LfFWJmoQ7oEzM4BE4oN8vz8cyfSXpvqT93EAynAMw0LK5CUwRvmRA+4kiNLaWU3
 b4y7hZRls4vjkyhdiGw==
X-Authority-Analysis: v=2.4 cv=aYf0Dhot c=1 sm=1 tr=0 ts=6b1cad29 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=VwQbUJbxAAAA:8 a=jIQo8A4GAAAA:8 a=8AirrxEcAAAA:8 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=tYI2ZH_K-Q7V5F1Bvw0A:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAwOCBTYWx0ZWRfXzYJRosPeXyq0
 59oAmNKWqca5Ih4tu2E761YZTDKt+IKhVqf0N8kmORbOjebmycbGHHnfpkr09SlwNqb0qTHHjm8
 0ooi9d3xBKLoWNV9/9iIKan5830Wq1g=
X-Proofpoint-GUID: Bze4RQcMDp3IYgY5HVL4QszWgl4fho2r
X-Proofpoint-ORIG-GUID: Bze4RQcMDp3IYgY5HVL4QszWgl4fho2r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 spamscore=0
 adultscore=0 impostorscore=0 suspectscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612120008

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
qSBEcmFzemlrIDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+DQotLS0NCiBDaGFuZ2VzIGluIHYz
Og0KIC0gUmViYXNlIG9uIEdyZWcncyB1c2ItdGVzdGluZyBicmFuY2gsIHdoaWNoIGhhcyBwYXRj
aGVzIDEtMiBvZiB2Mg0KIC0gUmVtb3ZlIERXQzNfREVGQVVMVF9QUk9QRVJUSUVTIGZyb20gdGhl
IG5ldyBkd2MzLXJvY2tjaGlwIGdsdWUNCiAtIExpbmsgdG8gdjI6IGh0dHBzOi8vbG9yZS5rZXJu
ZWwub3JnL2xpbnV4LXVzYi9jb3Zlci4xNzk2NDA2MDc0LmdpdC5UaGluaC5OZ3V5ZW5Ac3lub3Bz
eXMuY29tLw0KDQogQ2hhbmdlcyBpbiB2MjoNCiAtIENvbnZlcnQgZHdjMy1xY29tIHNraXBfcGh5
X2luaXQgdG8gdGhlIGZpeHVwX3Byb3BlcnRpZXMoKSBob29rDQogLSBDb2xsZWN0IHRhZ3MNCg0K
IGRyaXZlcnMvdXNiL2R3YzMvY29yZS5jICAgICAgICAgICAgICB8IDIxICsrKysrLS0tLS0tLS0t
LS0tLS0tLQ0KIGRyaXZlcnMvdXNiL2R3YzMvZHdjMy1hcHBsZS5jICAgICAgICB8ICAxIC0NCiBk
cml2ZXJzL3VzYi9kd2MzL2R3YzMtZ2VuZXJpYy1wbGF0LmMgfCAxOSArKysrKysrKysrKy0tLS0t
LS0tDQogZHJpdmVycy91c2IvZHdjMy9kd2MzLWdvb2dsZS5jICAgICAgIHwgIDEgLQ0KIGRyaXZl
cnMvdXNiL2R3YzMvZHdjMy1pbXguYyAgICAgICAgICB8ICA5ICsrKysrKystLQ0KIGRyaXZlcnMv
dXNiL2R3YzMvZHdjMy1xY29tLmMgICAgICAgICB8ICA5ICsrKysrKystLQ0KIGRyaXZlcnMvdXNi
L2R3YzMvZHdjMy1yb2NrY2hpcC5jICAgICB8ICAxIC0NCiBkcml2ZXJzL3VzYi9kd2MzL2dsdWUu
aCAgICAgICAgICAgICAgfCAxMCArKysrLS0tLS0tDQogOCBmaWxlcyBjaGFuZ2VkLCAzNCBpbnNl
cnRpb25zKCspLCAzNyBkZWxldGlvbnMoLSkNCg0KZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2R3
YzMvY29yZS5jIGIvZHJpdmVycy91c2IvZHdjMy9jb3JlLmMNCmluZGV4IDlmYmRjNjE5M2U4OC4u
ZjVhOGY5MDQwY2U5IDEwMDY0NA0KLS0tIGEvZHJpdmVycy91c2IvZHdjMy9jb3JlLmMNCisrKyBi
L2RyaXZlcnMvdXNiL2R3YzMvY29yZS5jDQpAQCAtMTczNSwyNyArMTczNSwxNCBAQCBzdGF0aWMg
dm9pZCBkd2MzX2NvcmVfZXhpdF9tb2RlKHN0cnVjdCBkd2MzICpkd2MpDQogCWR3YzNfc2V0X3By
dGNhcChkd2MsIERXQzNfR0NUTF9QUlRDQVBfREVWSUNFLCB0cnVlKTsNCiB9DQogDQotc3RhdGlj
IHZvaWQgZHdjM19nZXRfc29mdHdhcmVfcHJvcGVydGllcyhzdHJ1Y3QgZHdjMyAqZHdjLA0KLQkJ
CQkJIGNvbnN0IHN0cnVjdCBkd2MzX3Byb3BlcnRpZXMgKnByb3BlcnRpZXMpDQorc3RhdGljIHZv
aWQgZHdjM19nZXRfc29mdHdhcmVfcHJvcGVydGllcyhzdHJ1Y3QgZHdjMyAqZHdjKQ0KIHsNCiAJ
c3RydWN0IGRldmljZSAqdG1wZGV2Ow0KIAl1MTYgZ3NidXNjZmcwX3JlcWluZm87DQogCWludCBy
ZXQ7DQogDQotCWlmIChwcm9wZXJ0aWVzLT5uZWVkc19mdWxsX3JlaW5pdCkNCi0JCWR3Yy0+bmVl
ZHNfZnVsbF9yZWluaXQgPSB0cnVlOw0KLQ0KLQlpZiAocHJvcGVydGllcy0+c2tpcF9waHlfaW5p
dCkNCi0JCWR3Yy0+c2tpcF9waHlfaW5pdCA9IHRydWU7DQotDQogCWR3Yy0+Z3NidXNjZmcwX3Jl
cWluZm8gPSBEV0MzX0dTQlVTQ0ZHMF9SRVFJTkZPX1VOU1BFQ0lGSUVEOw0KIA0KLQlpZiAocHJv
cGVydGllcy0+Z3NidXNjZmcwX3JlcWluZm8gIT0NCi0JICAgIERXQzNfR1NCVVNDRkcwX1JFUUlO
Rk9fVU5TUEVDSUZJRUQpIHsNCi0JCWR3Yy0+Z3NidXNjZmcwX3JlcWluZm8gPSBwcm9wZXJ0aWVz
LT5nc2J1c2NmZzBfcmVxaW5mbzsNCi0JCXJldHVybjsNCi0JfQ0KLQ0KIAkvKg0KIAkgKiBJdGVy
YXRlIG92ZXIgYWxsIHBhcmVudCBub2RlcyBmb3IgZmluZGluZyBzd25vZGUgcHJvcGVydGllcw0K
IAkgKiBhbmQgbm9uLURUIChub24tQUJJKSBwcm9wZXJ0aWVzLg0KQEAgLTIzNzcsNyArMjM2NCwx
MCBAQCBpbnQgZHdjM19jb3JlX3Byb2JlKGNvbnN0IHN0cnVjdCBkd2MzX3Byb2JlX2RhdGEgKmRh
dGEpDQogCWR3Yy0+cmVnc19zaXplCT0gcmVzb3VyY2Vfc2l6ZSgmZHdjX3Jlcyk7DQogDQogCWR3
YzNfZ2V0X3Byb3BlcnRpZXMoZHdjKTsNCi0JZHdjM19nZXRfc29mdHdhcmVfcHJvcGVydGllcyhk
d2MsICZkYXRhLT5wcm9wZXJ0aWVzKTsNCisJZHdjM19nZXRfc29mdHdhcmVfcHJvcGVydGllcyhk
d2MpOw0KKw0KKwlpZiAoZGF0YS0+Zml4dXBfcHJvcGVydGllcykNCisJCWRhdGEtPmZpeHVwX3By
b3BlcnRpZXMoZHdjLCAmZHdjLT5wcm9wZXJ0aWVzKTsNCiANCiAJaWYgKGR3Yy0+c3lzZGV2X2lz
X3BhcmVudCkNCiAJCWR3Yy0+c3lzZGV2ID0gZHdjLT5kZXYtPnBhcmVudDsNCkBAIC0yNTUzLDcg
KzI1NDMsNiBAQCBzdGF0aWMgaW50IGR3YzNfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAq
cGRldikNCiANCiAJcHJvYmVfZGF0YS5kd2MgPSBkd2M7DQogCXByb2JlX2RhdGEucmVzID0gcmVz
Ow0KLQlwcm9iZV9kYXRhLnByb3BlcnRpZXMgPSBEV0MzX0RFRkFVTFRfUFJPUEVSVElFUzsNCiAN
CiAJcmV0dXJuIGR3YzNfY29yZV9wcm9iZSgmcHJvYmVfZGF0YSk7DQogfQ0KZGlmZiAtLWdpdCBh
L2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1hcHBsZS5jIGIvZHJpdmVycy91c2IvZHdjMy9kd2MzLWFw
cGxlLmMNCmluZGV4IDAzNWFlZWIwNWRkOC4uY2ZiMWY2YmUwNTgzIDEwMDY0NA0KLS0tIGEvZHJp
dmVycy91c2IvZHdjMy9kd2MzLWFwcGxlLmMNCisrKyBiL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1h
cHBsZS5jDQpAQCAtMTgxLDcgKzE4MSw2IEBAIHN0YXRpYyBpbnQgZHdjM19hcHBsZV9jb3JlX3By
b2JlKHN0cnVjdCBkd2MzX2FwcGxlICphcHBsZWR3YykNCiAJcHJvYmVfZGF0YS5yZXMgPSBhcHBs
ZWR3Yy0+bW1pb19yZXNvdXJjZTsNCiAJcHJvYmVfZGF0YS5pZ25vcmVfY2xvY2tzX2FuZF9yZXNl
dHMgPSB0cnVlOw0KIAlwcm9iZV9kYXRhLnNraXBfY29yZV9pbml0X21vZGUgPSB0cnVlOw0KLQlw
cm9iZV9kYXRhLnByb3BlcnRpZXMgPSBEV0MzX0RFRkFVTFRfUFJPUEVSVElFUzsNCiANCiAJcmV0
ID0gZHdjM19jb3JlX3Byb2JlKCZwcm9iZV9kYXRhKTsNCiAJaWYgKHJldCkNCmRpZmYgLS1naXQg
YS9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtZ2VuZXJpYy1wbGF0LmMgYi9kcml2ZXJzL3VzYi9kd2Mz
L2R3YzMtZ2VuZXJpYy1wbGF0LmMNCmluZGV4IGFkMDkwNjU4MjUwNS4uOWM3NzYyYmUzODk5IDEw
MDY0NA0KLS0tIGEvZHJpdmVycy91c2IvZHdjMy9kd2MzLWdlbmVyaWMtcGxhdC5jDQorKysgYi9k
cml2ZXJzL3VzYi9kd2MzL2R3YzMtZ2VuZXJpYy1wbGF0LmMNCkBAIC0zMyw3ICszMyw4IEBAIHN0
cnVjdCBkd2MzX2dlbmVyaWMgew0KIA0KIHN0cnVjdCBkd2MzX2dlbmVyaWNfY29uZmlnIHsNCiAJ
aW50ICgqaW5pdCkoc3RydWN0IGR3YzNfZ2VuZXJpYyAqZHdjM2cpOw0KLQlzdHJ1Y3QgZHdjM19w
cm9wZXJ0aWVzIHByb3BlcnRpZXM7DQorCXZvaWQgKCpmaXh1cF9wcm9wZXJ0aWVzKShzdHJ1Y3Qg
ZHdjMyAqZHdjLA0KKwkJCQkgc3RydWN0IGR3YzNfcHJvcGVydGllcyAqcHJvcHMpOw0KIH07DQog
DQogI2RlZmluZSB0b19kd2MzX2dlbmVyaWMoZCkgY29udGFpbmVyX29mKChkKSwgc3RydWN0IGR3
YzNfZ2VuZXJpYywgZHdjKQ0KQEAgLTEzNywxMiArMTM4LDEwIEBAIHN0YXRpYyBpbnQgZHdjM19n
ZW5lcmljX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpDQogCXByb2JlX2RhdGEu
aWdub3JlX2Nsb2Nrc19hbmRfcmVzZXRzID0gdHJ1ZTsNCiANCiAJcGxhdF9jb25maWcgPSBvZl9k
ZXZpY2VfZ2V0X21hdGNoX2RhdGEoZGV2KTsNCi0JaWYgKCFwbGF0X2NvbmZpZykgew0KLQkJcHJv
YmVfZGF0YS5wcm9wZXJ0aWVzID0gRFdDM19ERUZBVUxUX1BST1BFUlRJRVM7DQorCWlmICghcGxh
dF9jb25maWcpDQogCQlnb3RvIGNvcmVfcHJvYmU7DQotCX0NCiANCi0JcHJvYmVfZGF0YS5wcm9w
ZXJ0aWVzID0gcGxhdF9jb25maWctPnByb3BlcnRpZXM7DQorCXByb2JlX2RhdGEuZml4dXBfcHJv
cGVydGllcyA9IHBsYXRfY29uZmlnLT5maXh1cF9wcm9wZXJ0aWVzOw0KIAlpZiAocGxhdF9jb25m
aWctPmluaXQpIHsNCiAJCXJldCA9IHBsYXRfY29uZmlnLT5pbml0KGR3YzNnKTsNCiAJCWlmIChy
ZXQpDQpAQCAtMjIwLDE2ICsyMTksMjAgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBkZXZfcG1fb3Bz
IGR3YzNfZ2VuZXJpY19kZXZfcG1fb3BzID0gew0KIA0KIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZHdj
M19nZW5lcmljX2NvbmZpZyBzcGFjZW1pdF9rMV9kd2MzID0gew0KIAkuaW5pdCA9IGR3YzNfc3Bh
Y2VtaXRfazFfaW5pdCwNCi0JLnByb3BlcnRpZXMgPSBEV0MzX0RFRkFVTFRfUFJPUEVSVElFUywN
CiB9Ow0KIA0KK3N0YXRpYyB2b2lkIGR3YzNfbHMxMDI4YV9maXh1cF9wcm9wZXJ0aWVzKHN0cnVj
dCBkd2MzICpkd2MsDQorCQkJCQkgIHN0cnVjdCBkd2MzX3Byb3BlcnRpZXMgKnByb3BzKQ0KK3sN
CisJcHJvcHMtPmdzYnVzY2ZnMF9yZXFpbmZvID0gMHgyMjIyOw0KK30NCisNCiBzdGF0aWMgY29u
c3Qgc3RydWN0IGR3YzNfZ2VuZXJpY19jb25maWcgZnNsX2xzMTAyOF9kd2MzID0gew0KLQkucHJv
cGVydGllcy5nc2J1c2NmZzBfcmVxaW5mbyA9IDB4MjIyMiwNCisJLmZpeHVwX3Byb3BlcnRpZXMg
PSBkd2MzX2xzMTAyOGFfZml4dXBfcHJvcGVydGllcywNCiB9Ow0KIA0KIHN0YXRpYyBjb25zdCBz
dHJ1Y3QgZHdjM19nZW5lcmljX2NvbmZpZyBlaWM3NzAwX2R3YzMgPSAgew0KIAkuaW5pdCA9IGR3
YzNfZWljNzcwMF9pbml0LA0KLQkucHJvcGVydGllcyA9IERXQzNfREVGQVVMVF9QUk9QRVJUSUVT
LA0KIH07DQogDQogc3RhdGljIGNvbnN0IHN0cnVjdCBvZl9kZXZpY2VfaWQgZHdjM19nZW5lcmlj
X29mX21hdGNoW10gPSB7DQpkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvZHdjMy9kd2MzLWdvb2ds
ZS5jIGIvZHJpdmVycy91c2IvZHdjMy9kd2MzLWdvb2dsZS5jDQppbmRleCA2N2VkYTdmMGQ1Mjgu
LjIxM2MwMzA0OGFhMCAxMDA2NDQNCi0tLSBhL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1nb29nbGUu
Yw0KKysrIGIvZHJpdmVycy91c2IvZHdjMy9kd2MzLWdvb2dsZS5jDQpAQCAtNDQwLDcgKzQ0MCw2
IEBAIHN0YXRpYyBpbnQgZHdjM19nb29nbGVfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAq
cGRldikNCiAJcHJvYmVfZGF0YS5kd2MgPSAmZ29vZ2xlLT5kd2M7DQogCXByb2JlX2RhdGEucmVz
ID0gcmVzOw0KIAlwcm9iZV9kYXRhLmlnbm9yZV9jbG9ja3NfYW5kX3Jlc2V0cyA9IHRydWU7DQot
CXByb2JlX2RhdGEucHJvcGVydGllcyA9IERXQzNfREVGQVVMVF9QUk9QRVJUSUVTOw0KIAlyZXQg
PSBkd2MzX2NvcmVfcHJvYmUoJnByb2JlX2RhdGEpOw0KIAlpZiAocmV0KSAgew0KIAkJcmV0ID0g
ZGV2X2Vycl9wcm9iZShkZXYsIHJldCwgImZhaWxlZCB0byByZWdpc3RlciBEV0MzIENvcmVcbiIp
Ow0KZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1pbXguYyBiL2RyaXZlcnMvdXNi
L2R3YzMvZHdjMy1pbXguYw0KaW5kZXggNjRkYTEyMWE4Zjc2Li4zOTZkNzYzMTExMjAgMTAwNjQ0
DQotLS0gYS9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtaW14LmMNCisrKyBiL2RyaXZlcnMvdXNiL2R3
YzMvZHdjMy1pbXguYw0KQEAgLTE5Miw2ICsxOTIsMTIgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBz
b2Z0d2FyZV9ub2RlIGR3YzNfaW14X3N3bm9kZSA9IHsNCiAJLnByb3BlcnRpZXMgPSBkd2MzX2lt
eF9wcm9wZXJ0aWVzLA0KIH07DQogDQorc3RhdGljIHZvaWQgZHdjM19pbXhfZml4dXBfcHJvcGVy
dGllcyhzdHJ1Y3QgZHdjMyAqZHdjLA0KKwkJCQkgICAgICBzdHJ1Y3QgZHdjM19wcm9wZXJ0aWVz
ICpwcm9wcykNCit7DQorCXByb3BzLT5uZWVkc19mdWxsX3JlaW5pdCA9IHRydWU7DQorfQ0KKw0K
IHN0YXRpYyBpbnQgZHdjM19pbXhfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikN
CiB7DQogCXN0cnVjdCBkZXZpY2UJCSpkZXYgPSAmcGRldi0+ZGV2Ow0KQEAgLTI2NSw4ICsyNzEs
NyBAQCBzdGF0aWMgaW50IGR3YzNfaW14X3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBk
ZXYpDQogDQogCXByb2JlX2RhdGEucmVzID0gcmVzOw0KIAlwcm9iZV9kYXRhLmR3YyA9IGR3YzsN
Ci0JcHJvYmVfZGF0YS5wcm9wZXJ0aWVzID0gRFdDM19ERUZBVUxUX1BST1BFUlRJRVM7DQotCXBy
b2JlX2RhdGEucHJvcGVydGllcy5uZWVkc19mdWxsX3JlaW5pdCA9IHRydWU7DQorCXByb2JlX2Rh
dGEuZml4dXBfcHJvcGVydGllcyA9IGR3YzNfaW14X2ZpeHVwX3Byb3BlcnRpZXM7DQogDQogCXJl
dCA9IGR3YzNfY29yZV9wcm9iZSgmcHJvYmVfZGF0YSk7DQogCWlmIChyZXQpIHsNCmRpZmYgLS1n
aXQgYS9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtcWNvbS5jIGIvZHJpdmVycy91c2IvZHdjMy9kd2Mz
LXFjb20uYw0KaW5kZXggODUwZTM3N2FhYWI2Li5kOWY3YmZjZGMwY2QgMTAwNjQ0DQotLS0gYS9k
cml2ZXJzL3VzYi9kd2MzL2R3YzMtcWNvbS5jDQorKysgYi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMt
cWNvbS5jDQpAQCAtNjg3LDYgKzY4NywxMiBAQCBzdGF0aWMgc3RydWN0IGR3YzNfZ2x1ZV9vcHMg
ZHdjM19xY29tX2dsdWVfb3BzID0gew0KIAkucHJlX3J1bl9zdG9wCT0gZHdjM19xY29tX3J1bl9z
dG9wX25vdGlmaWVyLA0KIH07DQogDQorc3RhdGljIHZvaWQgZHdjM19xY29tX2ZpeHVwX3Byb3Bl
cnRpZXMoc3RydWN0IGR3YzMgKmR3YywNCisJCQkJICAgICAgIHN0cnVjdCBkd2MzX3Byb3BlcnRp
ZXMgKnByb3BzKQ0KK3sNCisJcHJvcHMtPnNraXBfcGh5X2luaXQgPSB0cnVlOw0KK30NCisNCiBz
dGF0aWMgaW50IGR3YzNfcWNvbV9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQ0K
IHsNCiAJc3RydWN0IGR3YzNfcHJvYmVfZGF0YQlwcm9iZV9kYXRhID0ge307DQpAQCAtNzk2LDgg
KzgwMiw3IEBAIHN0YXRpYyBpbnQgZHdjM19xY29tX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZp
Y2UgKnBkZXYpDQogCXByb2JlX2RhdGEuZHdjID0gJnFjb20tPmR3YzsNCiAJcHJvYmVfZGF0YS5y
ZXMgPSAmcmVzOw0KIAlwcm9iZV9kYXRhLmlnbm9yZV9jbG9ja3NfYW5kX3Jlc2V0cyA9IHRydWU7
DQotCXByb2JlX2RhdGEucHJvcGVydGllcyA9IERXQzNfREVGQVVMVF9QUk9QRVJUSUVTOw0KLQlw
cm9iZV9kYXRhLnByb3BlcnRpZXMuc2tpcF9waHlfaW5pdCA9IHRydWU7DQorCXByb2JlX2RhdGEu
Zml4dXBfcHJvcGVydGllcyA9IGR3YzNfcWNvbV9maXh1cF9wcm9wZXJ0aWVzOw0KIAlyZXQgPSBk
d2MzX2NvcmVfcHJvYmUoJnByb2JlX2RhdGEpOw0KIAlpZiAocmV0KSAgew0KIAkJcmV0ID0gZGV2
X2Vycl9wcm9iZShkZXYsIHJldCwgImZhaWxlZCB0byByZWdpc3RlciBEV0MzIENvcmVcbiIpOw0K
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1yb2NrY2hpcC5jIGIvZHJpdmVycy91
c2IvZHdjMy9kd2MzLXJvY2tjaGlwLmMNCmluZGV4IDI1YmYyNzk0YzFmYy4uYjdlZTg1OTNjMDc5
IDEwMDY0NA0KLS0tIGEvZHJpdmVycy91c2IvZHdjMy9kd2MzLXJvY2tjaGlwLmMNCisrKyBiL2Ry
aXZlcnMvdXNiL2R3YzMvZHdjMy1yb2NrY2hpcC5jDQpAQCAtMTQwLDcgKzE0MCw2IEBAIHN0YXRp
YyBpbnQgZHdjM19yb2NrY2hpcF9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQ0K
IA0KIAlwcm9iZV9kYXRhLmR3YyA9ICZkd2NfcmstPmR3YzsNCiAJcHJvYmVfZGF0YS5yZXMgPSBy
ZXM7DQotCXByb2JlX2RhdGEucHJvcGVydGllcyA9IERXQzNfREVGQVVMVF9QUk9QRVJUSUVTOw0K
IA0KIAlyZXR1cm4gZHdjM19jb3JlX3Byb2JlKCZwcm9iZV9kYXRhKTsNCiB9DQpkaWZmIC0tZ2l0
IGEvZHJpdmVycy91c2IvZHdjMy9nbHVlLmggYi9kcml2ZXJzL3VzYi9kd2MzL2dsdWUuaA0KaW5k
ZXggNmMyN2NlZGFkZjY2Li5hM2M4ZDMzOWYwNTAgMTAwNjQ0DQotLS0gYS9kcml2ZXJzL3VzYi9k
d2MzL2dsdWUuaA0KKysrIGIvZHJpdmVycy91c2IvZHdjMy9nbHVlLmgNCkBAIC05LDEwICs5LDYg
QEANCiAjaW5jbHVkZSA8bGludXgvdHlwZXMuaD4NCiAjaW5jbHVkZSAiY29yZS5oIg0KIA0KLSNk
ZWZpbmUgRFdDM19ERUZBVUxUX1BST1BFUlRJRVMgKChzdHJ1Y3QgZHdjM19wcm9wZXJ0aWVzKXsJ
CVwNCi0JLmdzYnVzY2ZnMF9yZXFpbmZvID0gRFdDM19HU0JVU0NGRzBfUkVRSU5GT19VTlNQRUNJ
RklFRCwJXA0KLQl9KQ0KLQ0KIC8qKg0KICAqIGR3YzNfcHJvYmVfZGF0YTogSW5pdGlhbGl6YXRp
b24gcGFyYW1ldGVycyBwYXNzZWQgdG8gZHdjM19jb3JlX3Byb2JlKCkNCiAgKiBAZHdjOiBSZWZl
cmVuY2UgdG8gZHdjMyBjb250ZXh0IHN0cnVjdHVyZQ0KQEAgLTIxLDE0ICsxNywxNiBAQA0KICAq
CQliZSBpZ25vcmVkIGJ5IHRoZSBEV0MzIGNvcmUsIGFzIHRoZXkgYXJlIG1hbmFnZWQgYnkgdGhl
IGdsdWUNCiAgKiBAc2tpcF9jb3JlX2luaXRfbW9kZTogU2tpcCB0aGUgZmluYWwgaW5pdGlhbGl6
YXRpb24gb2YgdGhlIHRhcmdldCBtb2RlLCBhcw0KICAqCQlpdCBtdXN0IGJlIG1hbmFnZWQgYnkg
dGhlIGdsdWUNCi0gKiBAcHJvcGVydGllczogZHdjMyBzb2Z0d2FyZSBtYW5hZ2UgcHJvcGVydGll
cw0KKyAqIEBmaXh1cF9wcm9wZXJ0aWVzOiBvcHRpb25hbCBob29rIHRvIHNldCBvciBvdmVycmlk
ZSBwcm9wZXJ0aWVzIGFmdGVyDQorICoJCXRoZSBjb3JlIHJlYWRzIHRoZW0gZnJvbSBEVA0KICAq
Lw0KIHN0cnVjdCBkd2MzX3Byb2JlX2RhdGEgew0KIAlzdHJ1Y3QgZHdjMyAqZHdjOw0KIAlzdHJ1
Y3QgcmVzb3VyY2UgKnJlczsNCiAJYm9vbCBpZ25vcmVfY2xvY2tzX2FuZF9yZXNldHM7DQogCWJv
b2wgc2tpcF9jb3JlX2luaXRfbW9kZTsNCi0Jc3RydWN0IGR3YzNfcHJvcGVydGllcyBwcm9wZXJ0
aWVzOw0KKwl2b2lkICgqZml4dXBfcHJvcGVydGllcykoc3RydWN0IGR3YzMgKmR3YywNCisJCQkJ
IHN0cnVjdCBkd2MzX3Byb3BlcnRpZXMgKnByb3BzKTsNCiB9Ow0KIA0KIC8qKg0KDQpiYXNlLWNv
bW1pdDogMDdjMjUwNDNiMjMzODM0ZWUwYzQwN2Y0MTg3NTE2MWY0ZmVhMWJiNg0KLS0gDQoyLjUz
LjANCg==
