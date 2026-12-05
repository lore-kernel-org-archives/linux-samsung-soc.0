Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796435036;
	b=L+NTIkcjAIsYjJD6M291twWD1OcGdmni0h4cDaX7ozReq41DI7UtnlLkQhEWUAjWFXEd
	 UMfCViXQNiT9cJ442ZcuKjkA7Pfse1e7jn6uq/dWYcPCgcx4BP7TmYKUfC/+fwNqtJOkr
	 45ncw8a93/g48ymikCHRKVMw6Lb46afeSw4c9OxHOF7hsIkZa3p8B5Bkhm39GHODTne8s
	 hArY5JescTE4aum/CkWCKyK+85bbHtQVsxzgRa7yaNRG9ROMEW7xHuPfXyuLUwE68FFvO
	 f0/qx+TvSimRVXBbabXARmWIyZlbK5dqFbnnHiwoIVOMKeNo2C1Uad2cuHktOYSnWxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435036;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6BScIQ+fJTN0uWyRcEaxpxz2gfB9AMmBMA5iI3Ckpe8=;
	b=CHOvMpS5TuMsqUZqzNlu9pTfUrUVyLoiZ7dKfTt1lqdgjdImSy0vTWcGsiwkbxJ36YpS
	 kHQdXIh/7MuuWOtynLGZ/ninVJa3ZGjLA4APF6ESQGT1F6fHZf4n9EJmItuSgxsa/30ip
	 h3IIdcmkAvRmxAtupGafSdV9kS9Zi1wWV6Pexee/gyH0OAdpbWQyM3KPVF7wtgJY/p10t
	 4er/SXjWpfl6UOTF3EYZRPIuO9HP4C9CRp0JHirWCxH7OUK4XC9T24nZqFZdyFZGjO7LF
	 bwsGjRb/DqT8/WXiqcGl8j/4MVKPjodMlz9TPMCbyc6JnB0Ta1ck8V+piv8ACBzjkPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=WTslKmFJ;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=jv2uWPQx;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=nA3CnCQm;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB801606A322;
	Sat,  5 Dec 2026 01:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB801606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=WTslKmFJ;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=jv2uWPQx;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=nA3CnCQm
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B51Tbi8773003;
	Fri, 4 Dec 2026 17:43:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=6BScIQ+fJTN0uWyRcEaxpxz2gfB9AMmBMA5iI3Ckpe8=; b=
	WTslKmFJ0CwjAGTmCZr5qTrGVqerXvOoABEpkrx3OVkoV+zNSVreFmZvy4qBF/WT
	Nj4q/enBoAUyDw642lpplB3LigwNoAj0qGZAFzMo1EIBPrUCicNkAXZmFzAn9WdN
	hfezSbiA9bxJQ4mKd9+KJfs4D8SFzYBPfSC38XuBT2bKLpvEbdXeGZz1n2svzyh/
	VNiygv3snyEAMkaqin+sZa3sHAn50zh2Mhvoh6+hazcv4G1A3NF8tDfz3O5Ngw90
	fZL5ymFbeo5FGPlKbDlxWQLSMBxb86WP5XCL/iACGEH3Yj1oN3Qr4tMv99XMrhcx
	ADu6cQKsfIjCxfwhex3shg==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jc3vg1qyk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 17:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796435001; bh=6BScIQ+fJTN0uWyRcEaxpxz2gfB9AMmBMA5iI3Ckpe8=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=jv2uWPQxNhsYvRCxv70OHCADxnADvH7iSIAJWhiHFWvOhszQeZ5WwwIGEGc5RsY92
	 5zBCnYJf/wBdx+7gdd+Ze2IQuXHv+SH8swU/kfcdsQlDg5bqggIaTp8KNGehSzNmWJ
	 kN5iBsh7/MbF9baVZ+dpUPGXvVlUd6F78ebOq/AGCw8KWMKeMhmNS6QLliY1ev+KTs
	 yjmGQp6iT52qtBziatXXAZ/O/Y9eJVmuXvKX9vbzFlz224aO+YiJD1KEWpthk6CKCx
	 bITzAzys4GmFn5PxkjLvVh4Lo80aZ+YNE0/9umP88WTuOk34wvGE7FOYZwzzIzu+nR
	 5q/cBUVGTiMuA==
Received: from mailhost.synopsys.com (badc-mailhost4.synopsys.com [10.192.0.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 1BC0E4019C;
	Sat,  5 Dec 2026 01:43:20 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id A5880A009E;
	Sat,  5 Dec 2026 01:43:18 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=nA3CnCQm;
	dkim-atps=neutral
Received: from BN1PR07CU003.outbound.protection.outlook.com (mail-bn1pr07cu00301.outbound.protection.outlook.com [40.93.12.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 2CBEF40105;
	Sat,  5 Dec 2026 01:43:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EZDi4v6TkYvS21eRwaG5nzFoj4UkPwizPEFrdIULDBsA8XTWKPxH+66F/TSbrkhVbsNEALBQlVHigv8yByYmtLVnAb1sGOHQMdnLk++SvVlKiAlOL38jDtEQaJOLy1JPKELIDEfqV0qW/0GzaZxP+7gJ8E7Omxkr5J8KJVYO1yWWc3STKCdJxRJdu9SVBj/lYUoqJ6lBHdpQ+YXbLutcPHIwQXnZWsLkfZzR3NY676ND9N6rpD6REV3oZa13Xl2lkZryPzL42Nt8RlZvNDnKZsWw1WXdczWoz0zewhrjww5hBYec3nqBhOPGn0EpHael1U6hfS5e2768OsoZAflJWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6BScIQ+fJTN0uWyRcEaxpxz2gfB9AMmBMA5iI3Ckpe8=;
 b=K26Bi8632iBQTPF305szLRTSBiWDbzJ1Van3YSV4LjU4bZPTf2cFPHW5Eaern6cY9n5wGLGZOtSlHQdeNdg/BVXOK9FsRchfoOJdDN+qlojCLZXf/7Q5CVY+VVV5V5awMLQQ96g1mMFRmUdFPp01Qe2XVPUUqhwwEFdFfM1a/+p3LLflpypxm3WvsVep/eTgBU/Vv6mhizKOS62XxGojCQSAn74hlIchZc19l/8G6uyf8O9ncX4YOAvNClE7AvZrr4o1j3uA2tE1wAQ1Nc1BfXo5Mptj9BvKpUB+8SfVW/k9mzir1chmlp9326qKIvqcMir1DeSGMVMP1XgktcU/qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6BScIQ+fJTN0uWyRcEaxpxz2gfB9AMmBMA5iI3Ckpe8=;
 b=nA3CnCQmSo85oRV4mh9SQGaBrIl+THYKEz48PbFx0v9BIB+Pu2iiaTmqu3b8t1b7dlxQSNI+AytTMmTq2zjm6itLragFXLxqyS4mnGsgIw+6KWYzdzmdzPrlD9sB8PW/aF9IucmH3tEjlOzTrtev+u+RH9ax4EfTlAbZvDLG7Iw=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by MN2PR12MB4287.namprd12.prod.outlook.com (2603:10b6:208:1dd::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sat, 5 Dec
 2026 01:43:11 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 01:43:10 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Frank Li <Frank.Li@nxp.com>,
        Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
        Peter Griffin <peter.griffin@linaro.org>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "linux-samsung-soc@vger.kernel.org" <linux-samsung-soc@vger.kernel.org>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        =?utf-8?B?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Neal Gompa <neal@gompa.dev>,
        "asahi@lists.linux.dev" <asahi@lists.linux.dev>,
        "imx@lists.linux.dev" <imx@lists.linux.dev>,
        Fabio Estevam <festevam@gmail.com>
Subject: Re: [PATCH 0/3] usb: dwc3: Let glue drivers override all dwc3
 properties
Thread-Topic: [PATCH 0/3] usb: dwc3: Let glue drivers override all dwc3
 properties
Thread-Index: AQHdfGdsHeidBYV59Ui+aMiQbfeKlrdL3RAAgAHd9YA=
Date: Sat, 5 Dec 2026 01:43:10 +0000
Message-ID: <axNrDwOovde3rakG@vbox>
References: <cover.1795559405.git.Thinh.Nguyen@synopsys.com>
 <2026120339-urology-thaw-c27f@gregkh>
In-Reply-To: <2026120339-urology-thaw-c27f@gregkh>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|MN2PR12MB4287:EE_
x-ms-office365-filtering-correlation-id: 9f079bc6-4577-42b9-7a40-08df52711e97
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|18002099003|22082099003|260925021911599003|38070700021|260925022911599003|56012099006|260925021311599003|261026121527099003|261022105027099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022075727099003|10067099003|11063799006|4143699003|6133799003|3023799007;
x-microsoft-antispam-message-info:
 6zLQEdoocVD9ECnjaIUH5pBXGYkX+SCdh5ysgiWoyHk5xi+vg8vj6g0WRLu5I13NyqCz1Vka0n86YLvTMkI6rZZLPZTlcqbYm4YKHPgXF7jDCubnrJan5BDe4lV3YBSZ780XyzybK/Uh5dl/Wib/NjOE+qqBozr9BVyLiIME4t+HR2pyKMnBiDa9UjHlIvSpHrc+nbKAQmwLsXx4GynKtk3TEVaZLSu99CmA9qrMyJanV1CeKTMEIVEpLZeX1/fWZElyu7E47mcJKgDoZZOKlZ//pZbKFJgx7Q7nzOwl4kbNtzw8vO0yQRKdnoNFtaGINtW+jNXVQgZfNylxnkSWhverjzImSwtFVBG9AOg37jIquV6DQkmZBC4YdZHPCmE/QOLI7V3ZiYTHHtKgxKirLA1fc7zdeJO7IkTHw1QfqeAqgZWq8UrioNIsgwk8L+NhCU9i5mqp9JBnD6qfd1yNJMeJ7fs+1/+Nd10m8Df3ITfR4u9LGsNVikXk2WJCt0LsEnCvgEaXHkUkyMRAhmBjlmTaCeD8EW6eWqEdcXu163P+SPMjbrohvKVMMtK0aABQmF8Yvn5qu9oZtvFeRnS5ehU609PvNpmgL1IUn2YcDWBOkrCv4Ksi5l86F9xhE+vW12l17qhNffgkij1m1BFEt+DCx2hkgrJDW5YOLw6SjtzkKq47CJCHBENhXOL3Wb+N
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(260925021911599003)(38070700021)(260925022911599003)(56012099006)(260925021311599003)(261026121527099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022075727099003)(10067099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SFF3NERBOHJsM1NkWHdBUWdyelY2TSsvenRqRVBrYTBaR3lJQUJ1ZjlwL0sx?=
 =?utf-8?B?cXdUQ0IzajlVTW1qb3VSVzNKa0VGTnJ5SzlyL1hMTHk0VG5RQ09FR1ZObUcz?=
 =?utf-8?B?MkJOeHp6UURtRlRVR3hpWm1nQXRWMVJ2ejRTSU52cDhqa003UjNtd0dueUNn?=
 =?utf-8?B?VkgwS1pGMlpsc1owa0FRZTVhL0p1cndIM0NGK1RkWXVYTUZsUmU5Wjc4b0NR?=
 =?utf-8?B?MkpaaG8zZThVaFd2b21BUW0yQmIrMk9xalNZUHNpb2FGZm5DWllMdlFUQ083?=
 =?utf-8?B?UndnYUY5emovZFR6T1BVZUxaYmU0Q1pReEhERTlQd3JmL1dCTVM0MWlpKzdB?=
 =?utf-8?B?eHBjOEwxOGRIdTVja0U3d3RjdStRK3VpaUR6Y0UyWm1LeEpPWDgrOUdLcVpx?=
 =?utf-8?B?WnlTSlFSZHlFbU1IajVzTXZWYnFTOTJGZjJOeGYyREoxakxYakJoVlhoZVk4?=
 =?utf-8?B?OS93UTIwcGhNamJ6T2s1N3U2dHF2RFlVV0QxT29aT2I3TGhCei8xZVp5Q2pX?=
 =?utf-8?B?WmFJMm1NMVdFeDlLU2NucHpheTEvUHZXK1FCT2FIVVQrR3NPRXVrV2RnT3Nv?=
 =?utf-8?B?aXdHWXhqWE1HVFRmcEhsV1IvK28vYmh1NEFkNHFiK0x3VU1ZUjRxUmtxMmRl?=
 =?utf-8?B?VmVBMTd0YkFUcDZXN0g5QWdiRUlnR0FZay8xLzBEYTcxMFBVU3hIbDhrTSsz?=
 =?utf-8?B?QjkwYTF1SE4yOXRZQlFhcnV5L3dobyt1WE5mOXVXbjV3TXVGb2IwVVpVbUxW?=
 =?utf-8?B?cXRMTlRMVGhYelZESFAzc21vajduOGVhaE9vSTZhMXJpd1dRd3U1VklMRUhH?=
 =?utf-8?B?eFJCSEZxNnhWbUV1aFhXaXUxYWZJSlgzY21sbXp0RFRqVXoxd0pJWCtCOHA1?=
 =?utf-8?B?VEsrcGkzRE9vOUJjeDNzMGdRZEpNeVROY3lYVVNBVHNyWVNyMDNiY2RCcE56?=
 =?utf-8?B?SGlaU0dOdHpLUmR1ZkdaNi9XZTkwUlNTVnA4aGZzNDZQc0p1YjhkOFpoMi9O?=
 =?utf-8?B?QkljL1hJZ3IxeHd3ZW9wY1Ivc01CcjNUenJUelliU09ab2l4d2s4S2ZTcnRP?=
 =?utf-8?B?VjczV3N1ZnlpVjJ1L0tpM2NoOHIwQ3Q0UXhxYldlaEtwTERFOHpHbzhodlVs?=
 =?utf-8?B?YjhxdEZnT0xzOGcvcEJjNFNVd1V4eWxMbmtsTmE4ZkFvREJaRWlXMmJlR0Q5?=
 =?utf-8?B?QWVxOWNFK0d3enV4U0JyUFJ5UkRLQVo5REdsU1g5ZExsbnVRSE51UE5XeUtF?=
 =?utf-8?B?NVp5bXFFUE9QZ1JPbk9ENXJuVnVGeCtjaWV4N085cURRQ3NjVGlrL25BeVc5?=
 =?utf-8?B?Z25FZncwL0ZTY1M4NEs4UEhlT0hYWVNkWEU3MUdoRXZ5Nm5lL25GM3pzdWZ5?=
 =?utf-8?B?ZkpLdkQzc09XWllmYVNlMnl0VkJjYld0NHNKOWpQeEdKalcweWgveGxORnBG?=
 =?utf-8?B?dWtuTURvTmFpYUpoaWhWemdEMUlaTTNLQUxBdkpLc3d1dy9EYmRIRDhOcG01?=
 =?utf-8?B?dzZZVmdGK0VrcnQ4dzlrb2x6NFFrRmtkNHRuWkhqYUVyRGxYZ1lwOWZKeHRC?=
 =?utf-8?B?bklsWlYwS2tCekQ1MDRMcWtzRzQ1S0QrZjc2Y0pHS3ZLNUx4aEdLQy80dXhF?=
 =?utf-8?B?cUdvUUd3TVh5dDc4ck5oZEdrbWNyc1lacktKSnEwaGVJN0xNVTRQMlB3ZUNM?=
 =?utf-8?B?ekZOci81VDh4SWkyZFE0K0JtaHMzcXZTcEhzZk9zMEROQU11MmtpMVhKQTdZ?=
 =?utf-8?B?MXorc3JxY0duVytldjRGRGRhWXpPR1BURHNtb2NLU21TSXAzdEdWR1FXT1ox?=
 =?utf-8?B?K1BXM211Ylc1cHJhRFV3YTBwTnBON1NhdXFOQUxlQnZCUDVONEpzQjRtSHpJ?=
 =?utf-8?B?amNyTlc4c3ByTkZlNlpHOGVtMlB6bFZvRnBJMlJGQWtwQWlnaVlpdjlqV0l1?=
 =?utf-8?B?ejdVVkw1Rk1PV21ReTZ3N1lPTnFkSUxTaWxOa2R1WGNjamZMWVJQeDBhOVY0?=
 =?utf-8?B?UElOeDAwNC9DZ1E3SzhPSUc2alh3RWNPVWNmNExmWjBPa21tYVlWVU5zckQx?=
 =?utf-8?B?RGNVQjdIWCt5V3lHS2t4RjdQSG1hbHlxRy96djVuSUtTNC90aUlzZ0s2UW5q?=
 =?utf-8?B?QXQza055bk1udDllUlRKeHByVGdpaG5uaFdBV1JpdllvZVJ0UlpJK0p6R1c0?=
 =?utf-8?B?bkU4TjZ2aURtbk84SmZjYm1TQUtvWStXejNLVHc1NnMrVVhpWG9xUnNUQkYz?=
 =?utf-8?B?dlFhOUhZSHRtRVpaeDRJcGt5em5WUW43cCtkblEvWFFvNWNkWE5UbXFaYUNu?=
 =?utf-8?B?aTFTaTFuODNIRWhKR0xWaDFxV3N1QWREc29iV1labjE0WmFDNzBvUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <CD652752A5B1D54E88CF1E063BE6D526@namprd12.prod.outlook.com>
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
	MhJVSPrBVN2RQj8r+2k16f+WaiaK56n/iCs+waBHJz4s9HNrOobyW5dv1QbCjD3zwQ+OwkaZ/qQsyL1hUGENg06glSiBb0a1QiTcqYdFI1zO+f8uNyg4xczowQvjCBIHjtbegAzgvxmm52//4zb4RlE/0nnf36vwcTyfaFQ9H5asuBBohbvcQs53BjyAuZOU1bADyYuCCa+fcvfh6tz8HIz4vqoiuC+p2bdAoNhCYDN9bOGiLNTRvJNyH0IQL2BUw484/FUUbae/xEtmmg7NVzvC/3zV3n2pyK3G7IqLwxeYtEdN+F3EmLJxAjuybtheAng0D1dx6S5W5WjPvPaF1w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	wARKURzLxZ5LSjYKcgzgpoNO/A0sJboIgpIBPmd8J3F17A4/JhQWyuQ201koWIh+sxqpUhng+2U9BsyLsRROeD8z5hOyhRcqcm/1JGHAlceCxzf+k7y+Q5FcF0ystpqossRvMgcNayFyrKFeL9OZwx01ui46aRbwIxLoAjwvlVEOfG0t4eAWwIlnduvWQdIsuAXup83mkI0pySjIY1619VE7f5n3VlxygfRm2vah5KibjgtM6pn0FzxbNEus4iv4YWCpJ2GBnNq6srfqLbTjhKJYTIwHwTjEYs6Bi3slZ8yXPV8wD0nUOfs9MmDSAy21qaa5xxBInexkfrEVXgcOdeaBqRJz/Ke+XbLqEv5RFctx5bMFhD7mLIr3/6rhALlt37LIeuIF4cNKEXIMOqYnmFeX0oiraPkXpdzZAEgcFojRhcN6URkfo791mogTg0hLITtCVOUkd4Gll8fUhSmTJrpKMFfTBig34kLACKgyHR6NE65H6fCtW4msZxUaQ96Swodbf1s6GmG90gKWVXZXnsMxE8WBVU3KY2Zp6z/WyLR8Ka7FoiPzfoDHmJ8nqDuhnAH9GrcQ5IsxEsd8JvFUJ5synNPI7I4crJlDUtFUI1h1muMr1i4k9gFzbjdlPnuTrOZ1knDzP1a5elhFV6Ghcg==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f079bc6-4577-42b9-7a40-08df52711e97
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 01:43:10.7821
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /dlnhn0QWPvHBmgDmubBu+RBn8zeSd3DjP/Fn7g/z4pimXKNNtHVzx8bmmnE3QpMFSmAJaCDMd5cyQi19OTAOA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4287
X-Proofpoint-GUID: X7nB8TYSPoD0AzEa8Znm4A0J5gqnB_uk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwNiBTYWx0ZWRfX/jPjrI5oijsV
 P+4/1zs8nbaQxyKFPlL5+jYuxzcezk498ZqeSeG3DaWpX8aHjspxeFAhRYlUm0z/+SuBV3Gb+6q
 DJ3OvYdfJf7+gcz8UtSmLYk92PM8SnZlgiF2QkkjxzjmLGKELoiLESjU8WGowhCy+Rf5hPNmo4t
 5of+IbyqsKp0t0oX2V1Yoto0Xd0JTguq9VkR5tr62LpWucXC4oKiOjpDPsEBr++BP8TNapbCvOR
 beJEtbuPl26VLIqqBlk2hbyUCSofzFfvfMjLI3KhgOw5/FPzFjp15ttRGAe4RhkZxDKwVtK8Z14
 0RiAL/GW7EXjuXRjWIhKHG4dfU3IyXN7ONtpfOkhB6337v1M7dMQJfIMkvs/+qRVBa37cf3wEjJ
 h1GTKVN6RA+tAjpqT/W4L6I4mR0uoG022nTFSOgXgNiooNe9yn0fLHv2LMG9c8AgkeIWRAgDiBn
 uen8CpB7timyzq/rUfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwNiBTYWx0ZWRfX5idiPpzbFwxf
 QoMPDzOVf/smdnC7qOcCXJNKA6daHm17iMcR/3pQY7b2JEYOAKZJnr7vW6Rq6rUmsBskYMvslzg
 76H2/u93qibF9jZt2JQy/2w5zO7FOwQ=
X-Authority-Analysis: v=2.4 cv=aIBlOr9m c=1 sm=1 tr=0 ts=6b136c3a cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=VwQbUJbxAAAA:8 a=jIQo8A4GAAAA:8 a=A7qaGpwS7mJi-htfAzcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: X7nB8TYSPoD0AzEa8Znm4A0J5gqnB_uk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 clxscore=1015 adultscore=0
 impostorscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 spamscore=0 bulkscore=0 priorityscore=1501 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612050006

T24gVGh1LCBEZWMgMDMsIDIwMjYsIEdyZWcgS3JvYWgtSGFydG1hbiB3cm90ZToNCj4gT24gVHVl
LCBOb3YgMjQsIDIwMjYgYXQgMTA6NTk6MTNQTSArMDAwMCwgVGhpbmggTmd1eWVuIHdyb3RlOg0K
PiA+IHN0cnVjdCBkd2MzX3Byb3BlcnRpZXMgZHVwbGljYXRlcyBmaWVsZHMgb2Ygc3RydWN0IGR3
YzMsIGFuZCBnbHVlDQo+ID4gZHJpdmVycyBjYW4gb25seSBzZXQgdHdvIG9mIHRoZW0uIERlZmlu
ZSBpdCBmcm9tIHN0cnVjdCBkd2MzIHdpdGgNCj4gPiBzdHJ1Y3RfZ3JvdXBfdGFnZ2VkKCkgYW5k
IHJlcGxhY2UgdGhlIHByb3BlcnRpZXMgdmFsdWUgaW4gc3RydWN0DQo+ID4gZHdjM19wcm9iZV9k
YXRhIHdpdGggYSBmaXh1cF9wcm9wZXJ0aWVzKCkgaG9vay4gVGhlIGhvb2sgcnVucyBhZnRlciB0
aGUNCj4gPiBEVCBwcm9wZXJ0aWVzIGFyZSByZWFkLCBzbyBnbHVlIGRyaXZlcnMgY2FuIHNldCBw
cm9wZXJ0aWVzIHRoYXQgRFQgZG9lcw0KPiA+IG5vdCBwcm92aWRlLCBvciBvdmVycmlkZSBEVCB2
YWx1ZXMuDQo+ID4gDQo+ID4gSSB1c2VkIEFJIHRvb2xzIHRvIGhlbHAgcmV2aWV3IHRoZSBjb2Rl
IGFuZCBwb2xpc2ggdGhlIGNvbW1pdCBtZXNzYWdlcy4NCj4gPiANCj4gPiANCj4gPiBUaGluaCBO
Z3V5ZW4gKDMpOg0KPiA+ICAgdXNiOiBkd2MzOiBHcm91cCBnbHVlLW92ZXJyaWRhYmxlIHByb3Bl
cnRpZXMgaW4gc3RydWN0IGR3YzMNCj4gPiAgIHVzYjogZHdjMzogTW92ZSBzeXNkZXYgc2VsZWN0
aW9uIGFuZCBjbGFtcCBvdXQgb2YgZHdjM19nZXRfcHJvcGVydGllcygpDQo+ID4gICB1c2I6IGR3
YzM6IEFsbG93IGdsdWUgZHJpdmVycyB0byBvdmVycmlkZSBhbGwgZHdjM19wcm9wZXJ0aWVzDQo+
IA0KPiBObyBsb25nZXIgYXBwbGllcyB0byBteSB1c2ItdGVzdGluZyB0cmVlLCBjYW4geW91IHJl
YmFzZSBhbmQgcmVzZW5kPw0KDQpTZW50IHYyOg0KaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGlu
dXgtdXNiL2NvdmVyLjE3OTY0MDYwNzQuZ2l0LlRoaW5oLk5ndXllbkBzeW5vcHN5cy5jb20vDQoN
ClRoYW5rcywNClRoaW5o
