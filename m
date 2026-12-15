Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797297179;
	b=tc2UNQC0e7tU4B75KhXSmfKkwQHz9oN41bXJgs5qaWpMX+65iJFiXBJvKhrSN+8NF9sc
	 3Y0RU0pHm8K1Vt9YrAD7wxSUG65b/9djbMpnHUrvAvlWl8TequPnYoc8IyOJ95bAMg4po
	 LRe+7V4GgAWfmTQzgJ0MMWkBzeRh3wOjo3lnoSKOg9zeSapR8r3eJaqxKbVaEBkxNvHAh
	 X4fxMOzwwWaCXRCZ/459IbHrFe7Dob+r9WrJFkUxZjjeMfxXWJuVaky9MKYhh6wOcaMpE
	 WYKjI32I4c/4BvDiXJTTagm5It5GuDFptPiblJ7w0zAPeObTqB/fzZkR7T3pv2mY9CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297179;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=n4QzHB7dpNrLuAwltHoBN87mmIOpfMC4tHI+3Jykdtg=;
	b=Y1x3Vk59JaVAaTIg/VEtne+3NkLnExJidgmlYbgvaenTYQNSHXSsrw2koRmt9ouiKHyj
	 YptEs6yqfB1bJZhOyGjF1lbes8XGGqZrcK4cIgZ3KFhThyq3kjzLm1Skdh8PG1Evp1d6Z
	 ItrdECEbfsvx3bvh3Fn0Lm18aRnsd8qxiKcHOZFI2jLRvGaZ/9UPtLxSNKyf2kr6uF7vH
	 jx8ABiLjVnl8qGSnoDuoKp8ZRTSFGz8tvUVVB603+1XYQOvSA16AAi1haJIdlSTyR8S6N
	 OGuKdaeVJX6SL0aiN/ig+5EJVN5WPqK+k+Rt0XVWw15+i/yxD01FlbVGqvtwj4QfVgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=db3e27TV;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=O4Pd+Xmj;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=g3qaciCt;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3789606A31D;
	Tue, 15 Dec 2026 01:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3789606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=db3e27TV;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=O4Pd+Xmj;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=g3qaciCt
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN79rR1913151;
	Mon, 14 Dec 2026 17:11:36 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=pfptdkimsnps; bh=n4QzHB7d
	pNrLuAwltHoBN87mmIOpfMC4tHI+3Jykdtg=; b=db3e27TVyuzggfspuW1LhcVU
	ck3rUdS3FHlrdU2nHCbZ2fd+gLSFDjY/caI3+MfnYaXg3xp3NDKrx8xGrgTCE5i/
	giBSLsxM85+UdROv/KZ1/VIJh0YMse59qyt69sC2lBw0mNzFr08iCLi3AMK0xLXu
	3LM+n2FZI519CN8G8nhSNiUhU+uWQvkg4RyK3NgncxE57ZBGbwtccoh5XQlO3yqL
	sGbA3FcT2oZPaD/vGNdJSuyFTz+prRfri5pYMPZByDG+0nmgQZXM3Kaz+rzCjXkf
	U09oSR8livFRxjccHmqT2eTMztuIgUsuI50FwTKB3Q17WwLWcNn55Sv44axpuA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jjmhu2hpr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 17:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797297095; bh=n4QzHB7dpNrLuAwltHoBN87mmIOpfMC4tHI+3Jykdtg=;
	h=From:To:CC:Subject:Date:From;
	b=O4Pd+Xmjzxlbf3lugZ6GVgCf5PwuN0oO4nH3caFHq6LcsW/EfF2GziQ5YnS5xfFYn
	 tMgJlOAQLrqv6J8iVVoWwGWwRCn3blJBiRDI/M+xJ+PWHP1CZ9yxyAeyyIyNBz7cHT
	 j9SLu9bO9GGjBvzTUNe8M/gO6x0OlK1wb/808znWomYAIhQqBI14r5ow4G/BTN49GQ
	 QqJlsQKbOfgIf2HMTnhqwTYCjlIWvE40mbFylhRBh79k8LG92CQC7T7D4kgAaMv+MT
	 6K93IcazQ0FkVe55IaYzuMthbPqP/QResPjw/tcGCMLPTON4DtUABT/qjomU4Ow20b
	 a9FaXNJqG0n3Q==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 612FC4019C;
	Tue, 15 Dec 2026 01:11:31 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay3.synopsys.com [10.202.1.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id C9BA3A0076;
	Tue, 15 Dec 2026 01:11:29 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=g3qaciCt;
	dkim-atps=neutral
Received: from DM5PR08CU004.outbound.protection.outlook.com (mail-dm5pr08cu00401.outbound.protection.outlook.com [40.93.13.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id E3D7F40113;
	Tue, 15 Dec 2026 01:11:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kWgMyNGAgxq1aCz4q69wDSn2DXSdxgwoyrpLq935Dl7viSmoIiqv3XGyHIf8XFq7RVsDLWsUjmAwucQkJknCHSSe6WnxSAovk2RIrk1YcoVpcx2ALtZIzQmIURBL8yE9A0H18v/+r1Fv/iDrn2x9h6z9NimGBrMp8aWZD0G17pD3oYe+glmbHiefk0iXlzVKc+WQnjEd8x1MJJJay4LrH/FszrQUbwA92OA/q+Z9QUe30sVjdKuSQgFPicHgNlOtzd2JpjkhQvsnlkFz9ayA/PDN+44flRkfID2Ol1mDepSPTRW7rRaAKwRCvKvf6Uv6a9z2LRoE+gHYEjwi4hV6jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n4QzHB7dpNrLuAwltHoBN87mmIOpfMC4tHI+3Jykdtg=;
 b=ef/xUv85te1qqb+oe4QMN9z8LTR7/lNPeic3NUmLKOTZ9im+h7P5839vvyv1wrVgwamoOaWPxshCloqTQCrov8m8g0cfNivVsL7acBo+LC/drof7cTkb6zjXAd89aov04koU0nNRChs2tbDApKZLjuf10IDe56xwOEfAA+NCJJa+y+uVpaPB9fmCUOEPVP8HoCc1PhW5VwuV172+zAjfKqIiRpAvjItaU2fAey912Rv/X0SVlov0S1u4JuoUt0uLj7yB0Ya/Dq/q8FR5JAoDBM/SSUEw7+Jrat0Z7ynfzdnmZoQOoITgvbAxRqpB6jD3Avv8qtwbvoEOv9j6FvBPhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n4QzHB7dpNrLuAwltHoBN87mmIOpfMC4tHI+3Jykdtg=;
 b=g3qaciCt9CxHAzGlEvCk7VEkD1E1n0BEXWlz3f9Lg6q8r1pJIzqBscEsDazkOA9tm8LBG3fwHsq5wvNJQbhCHRlB7Pw0WkscXePW0UxqObzjMpAK/H2QhYH7Ju8z4+mkbrJ1cdYIPj3X8g/zUHxP9wSDJdaPXyN5CEBdYs2W45g=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by PH7PR12MB7793.namprd12.prod.outlook.com (2603:10b6:510:270::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 01:11:14 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 01:11:14 +0000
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
        Fabio Estevam <festevam@gmail.com>, Marek Vasut <marex@nabladev.com>,
        Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Subject: [PATCH v4] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Thread-Topic: [PATCH v4] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Thread-Index: AQHdjDEui3eqHv50Akyg6mQJHoqhWQ==
Date: Tue, 15 Dec 2026 01:11:14 +0000
Message-ID:
 <81a4efa20537f9e134a82d4664acdca73528b8bb.1797296827.git.Thinh.Nguyen@synopsys.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|PH7PR12MB7793:EE_
x-ms-office365-filtering-correlation-id: f2f49f37-5d3d-4a47-8db0-08df5a4850a9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|56012099006|11063799006|261009223027099003|6133799003|3023799007|38070700021|18002099003|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|10067099003|261022105027099003;
x-microsoft-antispam-message-info:
 U0Sbso/GtQTHziPaINH9cJdNNQrxmWwL3Fqq8McFQzBXjScRvZLUW1c2rfpiRhFyUhAhSh0qEadvMAUihTppQom8jUSpJo90lRmPNkBU3pJhGKQnPmQzA7s4Q5yvI3188rg/GlTcNha/VAeeE7h8cPC85Y++ZGzsrHLadk7BAc4eCpgraVVvRLWnPxBR6AT2RJ9JO5GxJ6JGgriLT3cIVUjA/n9iv3+CMxk3jm5ZCg+A4U9gqEgORh2Ch6QSoXm/s6/KtX9cpc/8iD70NLxnjODXmMOCycONFhD3Jta6cz4OP8/XpEUCrHy57ebQOwUwscQOg2ZtzvmGJo0cZq2Sb3Zgejo+HWDWNKw8G4wTe6FBq3t5mi/OuG7pFU6PQ1741lkAgkeZ1zar2dDfRsioXx/qyG6IA8/jCoc5X7jBle5SC269iTWvcZBQT6yzPpgS2VL56PrUMOELU6+yIpV2Gc8zDy+H/yTlIm6H8G317JljeepakMT9zahi32OmaAclGOAvPKjvVOh1Vphs5PtZxUK7HXLkdLh01Wc/J2ep3dEcSSyca9tAZP/q0F/ge+YMlvuDMeVIIeU0cKLQ9MFP3uXouhMqn6qN7+XK8fuQJR04CrW6G5lEhTBXuTS2N6xq4IC0H6XQ0pqfRzbr1VcdFTVp1K24D+QFzA8Q6lHo2f7SA5b9XnEBD6N0plTg337f
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(38070700021)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(10067099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Vm5wOTZTWW9MUEUyeUtKbU81d1haeTVhb1A5NWZYV2VDT010cWxLSWZqMHpV?=
 =?utf-8?B?V2JiYnpzbWYwaTRXaHpPbGRzdFl3ZENjOWRFNlRyR3VCdjZtR2NIS0gySVh4?=
 =?utf-8?B?ZlZXaitEVEFTUU1ENnpxWjc5Z1UybnR4OHJ0RHB2cEVxQ3h3UTdDNWRLeUdl?=
 =?utf-8?B?V05oK2RUYVFhQytnYmRFSFJkUWhYNUJ2cFpmRmJyVDdUQzU5dWViRGQrdkhJ?=
 =?utf-8?B?TEYrVDRFcWFlcWRncDZGVms4bUlreU9GR1k3NHVkaHdZUVdXNXVQaEs2aERr?=
 =?utf-8?B?d1dFdlNPaWFTWUplM3FEbkJBelRnUmdtQ1NObU9zRUt2QUhEQkZSL1pvRlNK?=
 =?utf-8?B?MDRodG1sMk5kcCt2WnRLT0s0TGxjVUtScWw4QlFzd2srYVJJVUFqdUJoVHl3?=
 =?utf-8?B?eGtuc3FGWG9PcnIySDNvdGcxTU1CNWJYWk1OK3dBeHQvbnZrZ1VEbWI5YjU0?=
 =?utf-8?B?dDRJUzNNdzlxNkQzVm1KYkhlMHlNYytkdUN6RjVzc04zL2U4Yld4bkZHUHRv?=
 =?utf-8?B?d3YwSmJKbkhYWWVkR2VtbTVzeDVmUHc3T0Y1SUFaRW1wYjZkS1dOTm9XYWZt?=
 =?utf-8?B?eFBCOWhxS005YVh2NXI4TWJZeFR4bG83QmFTck5NRy9iVXNLMSsrckxKUTho?=
 =?utf-8?B?dVBJRFRxU2dENk9YSll3SjVXNG5BNGxHMFhwMXAvaitWaFU5bVA2ZldsakRp?=
 =?utf-8?B?V1Ywd1pmRHMxVmppcXdJdkZxWGp0UXg1MVFwTjdpL0d0TVNYa2tSanhnRlJN?=
 =?utf-8?B?Tm5RSXNSRjQ1R09vbk5aSjZRY21oNTNIMERkN2pmazRiY25pdHdWOWtNYXFJ?=
 =?utf-8?B?RmhBaHZyS0ZBUHNTR0Z0QS9zQzNVYVFURzhZVElORzQrMFBMOGprU2dCQy9h?=
 =?utf-8?B?WjllaUNsOWV6TFNERktOWUFZaXAyM0lWeVVGMzc1bGxGRnJpekE1RGJCTGlr?=
 =?utf-8?B?VzBYUXZnMmNmRDVPS1B6SE1HSUhZbjUrdkVVSVBQWXF0SDhKWFNOOXFiREl4?=
 =?utf-8?B?WW40U0dUdTJlZ3ZQcnNtRFJtR0tXcjV4bHhiMmNaaHk3QkNzdXpXOUN4ME9K?=
 =?utf-8?B?VjZDdGZ4WUFrNDJCaFNZMXlqQXR5NjhZTVR2SUlIbTRtcXF2MmFjZ2JxMitQ?=
 =?utf-8?B?QW5vSDgzaHd1YnQvQmFqMjFOZ3BCcFJEcFQ2OWh5Y2M0Vkx6bCtwV1NSd3Bj?=
 =?utf-8?B?STQyTWJ2YkFCSlBtMC92YTVWb044MnAwZVV5eFdVK3ZvajJmK1gralhTK3dv?=
 =?utf-8?B?L0tvQWJVbStySnBMVGhQQWNqcnZ5MVl3ZGpPRGVrS1RxYm1JY3hibUcxeEsw?=
 =?utf-8?B?d094K3RtUk91YXo2TEdKTDBJV0RUTlVETEt0OHY2WkVLNmxHSG1xVXZpNHBv?=
 =?utf-8?B?eTgrOXkwRG1Qb3Vta0g2UDd5c0F2M2RWM1lTNmplMC9PalRweS8xQmpmUU1k?=
 =?utf-8?B?U3dUeWJhSldBYmNKZ2hIREY5cWdUTjgyL0xvdHI1QzZ0VHY3YU90bFliQzI4?=
 =?utf-8?B?NkRScEZJT3M4bWdxcGNRdTZOdkYwdkRUK0ZIS0poTVY0Tk5YOGs0YjhGUUtG?=
 =?utf-8?B?OVlQd1BjajltSTdWU1h3YmNGajIvVWR3bVRxb2ZINlU1UFBIYnVsSkZ4cmwx?=
 =?utf-8?B?NFZ0RkFvUnNCNXVXZkFIVzFWT2hRWXR1R0NraDl5Q29RTkFtNmJMWThUY0RP?=
 =?utf-8?B?V3RjaVhrdlZFT0o5V242aHdyeUlSdmozRGlQY2RveHFWTTdiZXF3SkZ6d2hN?=
 =?utf-8?B?RjRrUnJTdDk4NFRVWDhicENaYUwwclNReTJnMFVuN1BtdHp5Q0xYSXlhV3dV?=
 =?utf-8?B?czRKaXRsVEtJWGV4aklUZllRcDNvczRmS1N5cFg3YTBMUGpBNHRrd2d5NHNB?=
 =?utf-8?B?ZDRCMkgreUdvb2I1NEIrK2xyamdKbWdKVDVRaU1PaytSakhJNWVoejJaenFv?=
 =?utf-8?B?ckJZcE1oUFVMTXUyaEphUzR3b051RCtHamdZMUlWcXFRQzJEanhQY3EvRDEz?=
 =?utf-8?B?UVliR1VSSTNiMGJYZW92OG9neEcrQ0haOXRXaStEKy9Qczc3NzFySWJLRWRN?=
 =?utf-8?B?eWp0VXZPTm1WOWNEUFZnVjcyQm1iUHpTeFdYWjg0cW1VMkRuMkhrNk5WY1dh?=
 =?utf-8?B?NXJpSE1nc2RMcmtoWktCaTdQZEI4OGFrQ0V2WSszL3VwTFdXb1h2WkFXMzRn?=
 =?utf-8?B?T1A3Um1RYzBHY3EwbFV2cVpTQ0xranh5TWxFZ2tiYlB4WERsN0VsK3owVGZF?=
 =?utf-8?B?VUwvT2g1Q21hU21MdEtSQ2hjUkx6aW5uNnl5ZWhyb2lVTWJPeTUzU0lKazVF?=
 =?utf-8?B?K2IrZWhTSDdEOEx5MG9xTU9oUkRBK2dsMGt0K24vYW14NmdGcVZaUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9BCA44C753CF8A45AEECB26240D5AFC4@namprd12.prod.outlook.com>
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
	orXUiq5HkcNTuKGNUxKmgDYHgIjPFzW7rnsaubRfqALDsJC8MUr4FkgjwELUGy3dw0UMPR3QYXYJ94jfQWVz2bveUQb05tRMja/eUbqdvyE84Ri08yxlOaeFeXTmlVoppVpW/lq3GQJgm8uGsQcCpxsWwqszWM/ZaPDCng+H4IwuOj3FtP4Gv8irGXrPfatGlszDD/EGm6Yyq6n6ZTfpHYmFSXY7zVMSfLFyBcICYzPGbZWRWDpF0wmWLvs14hnpxBLsok0r8WT2VuFLlnJlMkv5Qzr5ddxXOZSX15WMO0cQ4vQxKX5rzyAWTk5A3GSRi6Ji4z9QBKvd7CwLIN94gw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	z03pT3tQ+mEhzAwW0zsoOtH0T+Po5NPptAmNctFtvJ0IciUjTaqXcfRF7Zj8uzCWzj9gzaV6HMUFsdheQVbFvVes7k7q2c5xYnVZHS3DTcsiFV7yNON5AJGvCOPSkL3xr6AvgNiYDsqU2EMTlW8viwcAYeu5Sb44UM22TMAN9w/u8r51TEwlQkVMXk39DEiavln4PbhN42NWkaM+kQbbcvH68+xP3A12Db6zztqwBUM8ZlXpzZMZJ9TUKwPgi+Fni+NuxMp2JKKJson6Bx8HITsdbo5nm1bBoULvGeQMqEbcHU9vv5kqhy8wqs1cQoijDTwdT5weZRuJXSE6X5B+LStqx3IxqRfwSPHDuBx0C21flQrrAVGEsxvqVOSquWEfU/jCteZv2g1tPHYfoTIEV6IHLHI/MbLzNsaJxWoL6AzZZ8qI/0lz7wl7iytGfw4Y0MoIOHPiUFN8Cw9Qcr6XwIXpv+RvetqPpklAGWUrwod/41zE9ZEzvqARTZhHgXQw2LMh2TzYjROW4zSJzVLzCGejwtgPzfF7mNwvRMYL5uuv787XqsApTGq7RQ979yxVLpganYncosLPo7MO6HJJOEW7vqkvGf+DjmzxnFXhA7ac45Pwx1CYCWXvI6SIwNd/+dD0QsrSWnOSoyCDUYegRg==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2f49f37-5d3d-4a47-8db0-08df5a4850a9
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 01:11:14.6704
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DK+n1P/gVeRmdNK1+TPq/kkvCmq/SN3UmzQF1K+wT/mbjxf7tHI1bkp+7KvR6aGu9OwQJI2zKHQK3SWblcfjlA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7793
X-Authority-Analysis: v=2.4 cv=BJAmP1QG c=1 sm=1 tr=0 ts=6b2093c7 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=VwQbUJbxAAAA:8 a=jIQo8A4GAAAA:8 a=8AirrxEcAAAA:8 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=QX4gbG5DAAAA:8 a=wQ34vK2GTfBndCG9WsIA:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22 a=cvBusfyB2V15izCimMoJ:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwNCBTYWx0ZWRfX6C5dkc2iUeSf
 F6jREZw+Y5pSpBF8hE/wdSXbeMnxEjDIgiTnI+ZBDhBxOlVOZ8WY7mw5pQbEYmQsD2rzHoyHMKD
 RgAUNSCLQhsyc9BlFBBvs5B+b4+xDxQ=
X-Proofpoint-GUID: plr7B7eByWn6I7DRpb6Jp-Rdb6t1WKu-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwNCBTYWx0ZWRfX7fH4Oyyb4BaC
 Q+u3Bu09Bg9afIJZG+k3bb6zsUNSyzHJ+pAZfbv/pXpeBsxk6tmvMA3bKWY2U4QvvMmU791RX1w
 7HBsk/3UumS6BfslcbRrY8IJwnmSZPZBHVoSEPF0/z2+kl6Gz6U8CSrSqjzFOwyWmTI/fJCpjiC
 HGY5RHQ9LtbKylT1D5HbtBCKWMsgdeF5ln16FeWWh9fy4zsAMdYVfPMdo7vXEiIM3dxk48AFjKl
 PfnKGo4TnAUsgqNPQWvP73tkcv5vxr8ESjWQ88JnHLurq6XBuzFHo8bw/KFXto5YCsqOEwNfWzq
 DqJrJbLmA6cDWuzYu7paJcbio99Eyekr2qyCbauW2z17SXc0R/CWn9oB+zGZddtpqa9whqxC1n4
 NrYGIXGHtceSHT8xwxSy8tM8MkVG65pYsRMPxWfvT0FSLfiUxVqBkqOx3ESC5o89OAAlF64f6SH
 wMIEEVD63XKOK5z8tww==
X-Proofpoint-ORIG-GUID: plr7B7eByWn6I7DRpb6Jp-Rdb6t1WKu-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 lowpriorityscore=0 spamscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 phishscore=0 suspectscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150004

c3RydWN0IGR3YzNfcHJvcGVydGllcyBob2xkcyBhbGwgZ2x1ZS1vdmVycmlkYWJsZSBwcm9wZXJ0
aWVzLCBidXQgZ2x1ZQ0KZHJpdmVycyBjYW4gb25seSBzZXQgbmVlZHNfZnVsbF9yZWluaXQsIHNr
aXBfcGh5X2luaXQgYW5kDQpnc2J1c2NmZzBfcmVxaW5mby4NCg0KUmVwbGFjZSB0aGUgcHJvcGVy
dGllcyB2YWx1ZSBpbiBzdHJ1Y3QgZHdjM19wcm9iZV9kYXRhIHdpdGggYQ0KZml4dXBfcHJvcGVy
dGllcygpIGhvb2suIFRoZSBjb3JlIGNhbGxzIGl0IGFmdGVyIHJlYWRpbmcgdGhlIERUDQpwcm9w
ZXJ0aWVzLCBzbyBnbHVlIGRyaXZlcnMgY2FuIHNldCBwcm9wZXJ0aWVzIHRoYXQgRFQgZG9lcyBu
b3QNCnByb3ZpZGUsIG9yIG92ZXJyaWRlIERUIHZhbHVlcywgaW5jbHVkaW5nIGNsZWFyaW5nIHRo
ZW0sIHRvIGNvcnJlY3QNCmJyb2tlbiBTb0Mgc2V0dGluZ3MuIENvbnZlcnQgaW14LCBsczEwMjhh
IGFuZCBxY29tIHRvIHRoZSBob29rLg0KDQpTaWduZWQtb2ZmLWJ5OiBUaGluaCBOZ3V5ZW4gPFRo
aW5oLk5ndXllbkBzeW5vcHN5cy5jb20+DQpUZXN0ZWQtYnk6IFh1IFlhbmcgPHh1LnlhbmdfMkBu
eHAuY29tPiAjIGR3YzMtaW14LmMNClJldmlld2VkLWJ5OiBGcmFuayBMaSA8RnJhbmsuTGlAbnhw
LmNvbT4NCkFja2VkLWJ5OiBTdmVuIFBldGVyIDxzdmVuQGtlcm5lbC5vcmc+DQpUZXN0ZWQtYnk6
IEtyaXNobmEgS3VyYXBhdGkgPGtyaXNobmEua3VyYXBhdGlAb3NzLnF1YWxjb21tLmNvbT4NClJl
dmlld2VkLWJ5OiBBbmRyw6kgRHJhc3ppayA8YW5kcmUuZHJhc3ppa0BsaW5hcm8ub3JnPg0KUmV2
aWV3ZWQtYnk6IFNlYmFzdGlhbiBSZWljaGVsIDxzZWJhc3RpYW4ucmVpY2hlbEBjb2xsYWJvcmEu
Y29tPg0KLS0tDQogQ2hhbmdlcyBpbiB2NDoNCiAtIFJlYmFzZSBvbiBHcmVnJ3MgbGF0ZXN0IHVz
Yi10ZXN0aW5nIGJyYW5jaA0KIC0gUmVtb3ZlIERXQzNfREVGQVVMVF9QUk9QRVJUSUVTIGZyb20g
dGhlIG5ldyBzdG0zMm1wMjUgZ2x1ZSBpbg0KICAgZHdjMy1nZW5lcmljLXBsYXQsIHdoaWNoIHdh
cyBtZXJnZWQgYWZ0ZXIgdjMgYW5kIGJyb2tlIHRoZSBidWlsZA0KIC0gTWVudGlvbiBza2lwX3Bo
eV9pbml0IGluIHRoZSBjb21taXQgbWVzc2FnZQ0KIC0gQ29sbGVjdCB0YWdzDQogLSBMaW5rIHRv
IHYzOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC11c2IvYTAzMmRlYTFjN2ZmZDg2M2Fm
MTQ4MGM3NjM0NjZmOGIxMjdmODMwYy4xNzk3MDQwNjg0LmdpdC5UaGluaC5OZ3V5ZW5Ac3lub3Bz
eXMuY29tLw0KDQogQ2hhbmdlcyBpbiB2MzoNCiAtIFJlYmFzZSBvbiBHcmVnJ3MgdXNiLXRlc3Rp
bmcgYnJhbmNoLCB3aGljaCBoYXMgcGF0Y2hlcyAxLTIgb2YgdjINCiAtIFJlbW92ZSBEV0MzX0RF
RkFVTFRfUFJPUEVSVElFUyBmcm9tIHRoZSBuZXcgZHdjMy1yb2NrY2hpcCBnbHVlDQogLSBMaW5r
IHRvIHYyOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC11c2IvY292ZXIuMTc5NjQwNjA3
NC5naXQuVGhpbmguTmd1eWVuQHN5bm9wc3lzLmNvbS8NCg0KIENoYW5nZXMgaW4gdjI6DQogLSBD
b252ZXJ0IGR3YzMtcWNvbSBza2lwX3BoeV9pbml0IHRvIHRoZSBmaXh1cF9wcm9wZXJ0aWVzKCkg
aG9vaw0KIC0gQ29sbGVjdCB0YWdzDQoNCiBkcml2ZXJzL3VzYi9kd2MzL2NvcmUuYyAgICAgICAg
ICAgICAgfCAyMSArKysrKy0tLS0tLS0tLS0tLS0tLS0NCiBkcml2ZXJzL3VzYi9kd2MzL2R3YzMt
YXBwbGUuYyAgICAgICAgfCAgMSAtDQogZHJpdmVycy91c2IvZHdjMy9kd2MzLWdlbmVyaWMtcGxh
dC5jIHwgMjAgKysrKysrKysrKystLS0tLS0tLS0NCiBkcml2ZXJzL3VzYi9kd2MzL2R3YzMtZ29v
Z2xlLmMgICAgICAgfCAgMSAtDQogZHJpdmVycy91c2IvZHdjMy9kd2MzLWlteC5jICAgICAgICAg
IHwgIDkgKysrKysrKy0tDQogZHJpdmVycy91c2IvZHdjMy9kd2MzLXFjb20uYyAgICAgICAgIHwg
IDkgKysrKysrKy0tDQogZHJpdmVycy91c2IvZHdjMy9kd2MzLXJvY2tjaGlwLmMgICAgIHwgIDEg
LQ0KIGRyaXZlcnMvdXNiL2R3YzMvZ2x1ZS5oICAgICAgICAgICAgICB8IDEwICsrKystLS0tLS0N
CiA4IGZpbGVzIGNoYW5nZWQsIDM0IGluc2VydGlvbnMoKyksIDM4IGRlbGV0aW9ucygtKQ0KDQpk
aWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvZHdjMy9jb3JlLmMgYi9kcml2ZXJzL3VzYi9kd2MzL2Nv
cmUuYw0KaW5kZXggYTQ5MDNjMGY0OGUyLi40NmQ3OTNkMjA1NzYgMTAwNjQ0DQotLS0gYS9kcml2
ZXJzL3VzYi9kd2MzL2NvcmUuYw0KKysrIGIvZHJpdmVycy91c2IvZHdjMy9jb3JlLmMNCkBAIC0x
NzM1LDI3ICsxNzM1LDE0IEBAIHN0YXRpYyB2b2lkIGR3YzNfY29yZV9leGl0X21vZGUoc3RydWN0
IGR3YzMgKmR3YykNCiAJZHdjM19zZXRfcHJ0Y2FwKGR3YywgRFdDM19HQ1RMX1BSVENBUF9ERVZJ
Q0UsIHRydWUpOw0KIH0NCiANCi1zdGF0aWMgdm9pZCBkd2MzX2dldF9zb2Z0d2FyZV9wcm9wZXJ0
aWVzKHN0cnVjdCBkd2MzICpkd2MsDQotCQkJCQkgY29uc3Qgc3RydWN0IGR3YzNfcHJvcGVydGll
cyAqcHJvcGVydGllcykNCitzdGF0aWMgdm9pZCBkd2MzX2dldF9zb2Z0d2FyZV9wcm9wZXJ0aWVz
KHN0cnVjdCBkd2MzICpkd2MpDQogew0KIAlzdHJ1Y3QgZGV2aWNlICp0bXBkZXY7DQogCXUxNiBn
c2J1c2NmZzBfcmVxaW5mbzsNCiAJaW50IHJldDsNCiANCi0JaWYgKHByb3BlcnRpZXMtPm5lZWRz
X2Z1bGxfcmVpbml0KQ0KLQkJZHdjLT5uZWVkc19mdWxsX3JlaW5pdCA9IHRydWU7DQotDQotCWlm
IChwcm9wZXJ0aWVzLT5za2lwX3BoeV9pbml0KQ0KLQkJZHdjLT5za2lwX3BoeV9pbml0ID0gdHJ1
ZTsNCi0NCiAJZHdjLT5nc2J1c2NmZzBfcmVxaW5mbyA9IERXQzNfR1NCVVNDRkcwX1JFUUlORk9f
VU5TUEVDSUZJRUQ7DQogDQotCWlmIChwcm9wZXJ0aWVzLT5nc2J1c2NmZzBfcmVxaW5mbyAhPQ0K
LQkgICAgRFdDM19HU0JVU0NGRzBfUkVRSU5GT19VTlNQRUNJRklFRCkgew0KLQkJZHdjLT5nc2J1
c2NmZzBfcmVxaW5mbyA9IHByb3BlcnRpZXMtPmdzYnVzY2ZnMF9yZXFpbmZvOw0KLQkJcmV0dXJu
Ow0KLQl9DQotDQogCS8qDQogCSAqIEl0ZXJhdGUgb3ZlciBhbGwgcGFyZW50IG5vZGVzIGZvciBm
aW5kaW5nIHN3bm9kZSBwcm9wZXJ0aWVzDQogCSAqIGFuZCBub24tRFQgKG5vbi1BQkkpIHByb3Bl
cnRpZXMuDQpAQCAtMjM3Nyw3ICsyMzY0LDEwIEBAIGludCBkd2MzX2NvcmVfcHJvYmUoY29uc3Qg
c3RydWN0IGR3YzNfcHJvYmVfZGF0YSAqZGF0YSkNCiAJZHdjLT5yZWdzX3NpemUJPSByZXNvdXJj
ZV9zaXplKCZkd2NfcmVzKTsNCiANCiAJZHdjM19nZXRfcHJvcGVydGllcyhkd2MpOw0KLQlkd2Mz
X2dldF9zb2Z0d2FyZV9wcm9wZXJ0aWVzKGR3YywgJmRhdGEtPnByb3BlcnRpZXMpOw0KKwlkd2Mz
X2dldF9zb2Z0d2FyZV9wcm9wZXJ0aWVzKGR3Yyk7DQorDQorCWlmIChkYXRhLT5maXh1cF9wcm9w
ZXJ0aWVzKQ0KKwkJZGF0YS0+Zml4dXBfcHJvcGVydGllcyhkd2MsICZkd2MtPnByb3BlcnRpZXMp
Ow0KIA0KIAlpZiAoZHdjLT5zeXNkZXZfaXNfcGFyZW50KQ0KIAkJZHdjLT5zeXNkZXYgPSBkd2Mt
PmRldi0+cGFyZW50Ow0KQEAgLTI1NTEsNyArMjU0MSw2IEBAIHN0YXRpYyBpbnQgZHdjM19wcm9i
ZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQ0KIA0KIAlwcm9iZV9kYXRhLmR3YyA9IGR3
YzsNCiAJcHJvYmVfZGF0YS5yZXMgPSByZXM7DQotCXByb2JlX2RhdGEucHJvcGVydGllcyA9IERX
QzNfREVGQVVMVF9QUk9QRVJUSUVTOw0KIA0KIAlyZXR1cm4gZHdjM19jb3JlX3Byb2JlKCZwcm9i
ZV9kYXRhKTsNCiB9DQpkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvZHdjMy9kd2MzLWFwcGxlLmMg
Yi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtYXBwbGUuYw0KaW5kZXggMDM1YWVlYjA1ZGQ4Li5jZmIx
ZjZiZTA1ODMgMTAwNjQ0DQotLS0gYS9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtYXBwbGUuYw0KKysr
IGIvZHJpdmVycy91c2IvZHdjMy9kd2MzLWFwcGxlLmMNCkBAIC0xODEsNyArMTgxLDYgQEAgc3Rh
dGljIGludCBkd2MzX2FwcGxlX2NvcmVfcHJvYmUoc3RydWN0IGR3YzNfYXBwbGUgKmFwcGxlZHdj
KQ0KIAlwcm9iZV9kYXRhLnJlcyA9IGFwcGxlZHdjLT5tbWlvX3Jlc291cmNlOw0KIAlwcm9iZV9k
YXRhLmlnbm9yZV9jbG9ja3NfYW5kX3Jlc2V0cyA9IHRydWU7DQogCXByb2JlX2RhdGEuc2tpcF9j
b3JlX2luaXRfbW9kZSA9IHRydWU7DQotCXByb2JlX2RhdGEucHJvcGVydGllcyA9IERXQzNfREVG
QVVMVF9QUk9QRVJUSUVTOw0KIA0KIAlyZXQgPSBkd2MzX2NvcmVfcHJvYmUoJnByb2JlX2RhdGEp
Ow0KIAlpZiAocmV0KQ0KZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1nZW5lcmlj
LXBsYXQuYyBiL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1nZW5lcmljLXBsYXQuYw0KaW5kZXggYjMy
ZmNiZjhjZTIxLi41MDZlMjA4NzQyNzggMTAwNjQ0DQotLS0gYS9kcml2ZXJzL3VzYi9kd2MzL2R3
YzMtZ2VuZXJpYy1wbGF0LmMNCisrKyBiL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1nZW5lcmljLXBs
YXQuYw0KQEAgLTQwLDcgKzQwLDggQEAgc3RydWN0IGR3YzNfZ2VuZXJpYyB7DQogDQogc3RydWN0
IGR3YzNfZ2VuZXJpY19jb25maWcgew0KIAlpbnQgKCppbml0KShzdHJ1Y3QgZHdjM19nZW5lcmlj
ICpkd2MzZyk7DQotCXN0cnVjdCBkd2MzX3Byb3BlcnRpZXMgcHJvcGVydGllczsNCisJdm9pZCAo
KmZpeHVwX3Byb3BlcnRpZXMpKHN0cnVjdCBkd2MzICpkd2MsDQorCQkJCSBzdHJ1Y3QgZHdjM19w
cm9wZXJ0aWVzICpwcm9wcyk7DQogfTsNCiANCiAjZGVmaW5lIHRvX2R3YzNfZ2VuZXJpYyhkKSBj
b250YWluZXJfb2YoKGQpLCBzdHJ1Y3QgZHdjM19nZW5lcmljLCBkd2MpDQpAQCAtMTc3LDEyICsx
NzgsMTAgQEAgc3RhdGljIGludCBkd2MzX2dlbmVyaWNfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2Rl
dmljZSAqcGRldikNCiAJcHJvYmVfZGF0YS5pZ25vcmVfY2xvY2tzX2FuZF9yZXNldHMgPSB0cnVl
Ow0KIA0KIAlwbGF0X2NvbmZpZyA9IG9mX2RldmljZV9nZXRfbWF0Y2hfZGF0YShkZXYpOw0KLQlp
ZiAoIXBsYXRfY29uZmlnKSB7DQotCQlwcm9iZV9kYXRhLnByb3BlcnRpZXMgPSBEV0MzX0RFRkFV
TFRfUFJPUEVSVElFUzsNCisJaWYgKCFwbGF0X2NvbmZpZykNCiAJCWdvdG8gY29yZV9wcm9iZTsN
Ci0JfQ0KIA0KLQlwcm9iZV9kYXRhLnByb3BlcnRpZXMgPSBwbGF0X2NvbmZpZy0+cHJvcGVydGll
czsNCisJcHJvYmVfZGF0YS5maXh1cF9wcm9wZXJ0aWVzID0gcGxhdF9jb25maWctPmZpeHVwX3By
b3BlcnRpZXM7DQogCWlmIChwbGF0X2NvbmZpZy0+aW5pdCkgew0KIAkJcmV0ID0gcGxhdF9jb25m
aWctPmluaXQoZHdjM2cpOw0KIAkJaWYgKHJldCkNCkBAIC0yNjAsMjEgKzI1OSwyNCBAQCBzdGF0
aWMgY29uc3Qgc3RydWN0IGRldl9wbV9vcHMgZHdjM19nZW5lcmljX2Rldl9wbV9vcHMgPSB7DQog
DQogc3RhdGljIGNvbnN0IHN0cnVjdCBkd2MzX2dlbmVyaWNfY29uZmlnIHNwYWNlbWl0X2sxX2R3
YzMgPSB7DQogCS5pbml0ID0gZHdjM19zcGFjZW1pdF9rMV9pbml0LA0KLQkucHJvcGVydGllcyA9
IERXQzNfREVGQVVMVF9QUk9QRVJUSUVTLA0KIH07DQogDQorc3RhdGljIHZvaWQgZHdjM19sczEw
MjhhX2ZpeHVwX3Byb3BlcnRpZXMoc3RydWN0IGR3YzMgKmR3YywNCisJCQkJCSAgc3RydWN0IGR3
YzNfcHJvcGVydGllcyAqcHJvcHMpDQorew0KKwlwcm9wcy0+Z3NidXNjZmcwX3JlcWluZm8gPSAw
eDIyMjI7DQorfQ0KKw0KIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZHdjM19nZW5lcmljX2NvbmZpZyBm
c2xfbHMxMDI4X2R3YzMgPSB7DQotCS5wcm9wZXJ0aWVzLmdzYnVzY2ZnMF9yZXFpbmZvID0gMHgy
MjIyLA0KKwkuZml4dXBfcHJvcGVydGllcyA9IGR3YzNfbHMxMDI4YV9maXh1cF9wcm9wZXJ0aWVz
LA0KIH07DQogDQogc3RhdGljIGNvbnN0IHN0cnVjdCBkd2MzX2dlbmVyaWNfY29uZmlnIGVpYzc3
MDBfZHdjMyA9ICB7DQogCS5pbml0ID0gZHdjM19laWM3NzAwX2luaXQsDQotCS5wcm9wZXJ0aWVz
ID0gRFdDM19ERUZBVUxUX1BST1BFUlRJRVMsDQogfTsNCiANCiBzdGF0aWMgY29uc3Qgc3RydWN0
IGR3YzNfZ2VuZXJpY19jb25maWcgc3RtMzJtcDI1X2R3YzMgPSAgew0KIAkuaW5pdCA9IGR3YzNf
c3RtMzJtcDI1X2luaXQsDQotCS5wcm9wZXJ0aWVzID0gRFdDM19ERUZBVUxUX1BST1BFUlRJRVMs
DQogfTsNCiANCiBzdGF0aWMgY29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBkd2MzX2dlbmVyaWNf
b2ZfbWF0Y2hbXSA9IHsNCmRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtZ29vZ2xl
LmMgYi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtZ29vZ2xlLmMNCmluZGV4IDY3ZWRhN2YwZDUyOC4u
MjEzYzAzMDQ4YWEwIDEwMDY0NA0KLS0tIGEvZHJpdmVycy91c2IvZHdjMy9kd2MzLWdvb2dsZS5j
DQorKysgYi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtZ29vZ2xlLmMNCkBAIC00NDAsNyArNDQwLDYg
QEAgc3RhdGljIGludCBkd2MzX2dvb2dsZV9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpw
ZGV2KQ0KIAlwcm9iZV9kYXRhLmR3YyA9ICZnb29nbGUtPmR3YzsNCiAJcHJvYmVfZGF0YS5yZXMg
PSByZXM7DQogCXByb2JlX2RhdGEuaWdub3JlX2Nsb2Nrc19hbmRfcmVzZXRzID0gdHJ1ZTsNCi0J
cHJvYmVfZGF0YS5wcm9wZXJ0aWVzID0gRFdDM19ERUZBVUxUX1BST1BFUlRJRVM7DQogCXJldCA9
IGR3YzNfY29yZV9wcm9iZSgmcHJvYmVfZGF0YSk7DQogCWlmIChyZXQpICB7DQogCQlyZXQgPSBk
ZXZfZXJyX3Byb2JlKGRldiwgcmV0LCAiZmFpbGVkIHRvIHJlZ2lzdGVyIERXQzMgQ29yZVxuIik7
DQpkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvZHdjMy9kd2MzLWlteC5jIGIvZHJpdmVycy91c2Iv
ZHdjMy9kd2MzLWlteC5jDQppbmRleCA2NGRhMTIxYThmNzYuLjM5NmQ3NjMxMTEyMCAxMDA2NDQN
Ci0tLSBhL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1pbXguYw0KKysrIGIvZHJpdmVycy91c2IvZHdj
My9kd2MzLWlteC5jDQpAQCAtMTkyLDYgKzE5MiwxMiBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IHNv
ZnR3YXJlX25vZGUgZHdjM19pbXhfc3dub2RlID0gew0KIAkucHJvcGVydGllcyA9IGR3YzNfaW14
X3Byb3BlcnRpZXMsDQogfTsNCiANCitzdGF0aWMgdm9pZCBkd2MzX2lteF9maXh1cF9wcm9wZXJ0
aWVzKHN0cnVjdCBkd2MzICpkd2MsDQorCQkJCSAgICAgIHN0cnVjdCBkd2MzX3Byb3BlcnRpZXMg
KnByb3BzKQ0KK3sNCisJcHJvcHMtPm5lZWRzX2Z1bGxfcmVpbml0ID0gdHJ1ZTsNCit9DQorDQog
c3RhdGljIGludCBkd2MzX2lteF9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQ0K
IHsNCiAJc3RydWN0IGRldmljZQkJKmRldiA9ICZwZGV2LT5kZXY7DQpAQCAtMjY1LDggKzI3MSw3
IEBAIHN0YXRpYyBpbnQgZHdjM19pbXhfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRl
dikNCiANCiAJcHJvYmVfZGF0YS5yZXMgPSByZXM7DQogCXByb2JlX2RhdGEuZHdjID0gZHdjOw0K
LQlwcm9iZV9kYXRhLnByb3BlcnRpZXMgPSBEV0MzX0RFRkFVTFRfUFJPUEVSVElFUzsNCi0JcHJv
YmVfZGF0YS5wcm9wZXJ0aWVzLm5lZWRzX2Z1bGxfcmVpbml0ID0gdHJ1ZTsNCisJcHJvYmVfZGF0
YS5maXh1cF9wcm9wZXJ0aWVzID0gZHdjM19pbXhfZml4dXBfcHJvcGVydGllczsNCiANCiAJcmV0
ID0gZHdjM19jb3JlX3Byb2JlKCZwcm9iZV9kYXRhKTsNCiAJaWYgKHJldCkgew0KZGlmZiAtLWdp
dCBhL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1xY29tLmMgYi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMt
cWNvbS5jDQppbmRleCA4NTBlMzc3YWFhYjYuLmQ5ZjdiZmNkYzBjZCAxMDA2NDQNCi0tLSBhL2Ry
aXZlcnMvdXNiL2R3YzMvZHdjMy1xY29tLmMNCisrKyBiL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1x
Y29tLmMNCkBAIC02ODcsNiArNjg3LDEyIEBAIHN0YXRpYyBzdHJ1Y3QgZHdjM19nbHVlX29wcyBk
d2MzX3Fjb21fZ2x1ZV9vcHMgPSB7DQogCS5wcmVfcnVuX3N0b3AJPSBkd2MzX3Fjb21fcnVuX3N0
b3Bfbm90aWZpZXIsDQogfTsNCiANCitzdGF0aWMgdm9pZCBkd2MzX3Fjb21fZml4dXBfcHJvcGVy
dGllcyhzdHJ1Y3QgZHdjMyAqZHdjLA0KKwkJCQkgICAgICAgc3RydWN0IGR3YzNfcHJvcGVydGll
cyAqcHJvcHMpDQorew0KKwlwcm9wcy0+c2tpcF9waHlfaW5pdCA9IHRydWU7DQorfQ0KKw0KIHN0
YXRpYyBpbnQgZHdjM19xY29tX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpDQog
ew0KIAlzdHJ1Y3QgZHdjM19wcm9iZV9kYXRhCXByb2JlX2RhdGEgPSB7fTsNCkBAIC03OTYsOCAr
ODAyLDcgQEAgc3RhdGljIGludCBkd2MzX3Fjb21fcHJvYmUoc3RydWN0IHBsYXRmb3JtX2Rldmlj
ZSAqcGRldikNCiAJcHJvYmVfZGF0YS5kd2MgPSAmcWNvbS0+ZHdjOw0KIAlwcm9iZV9kYXRhLnJl
cyA9ICZyZXM7DQogCXByb2JlX2RhdGEuaWdub3JlX2Nsb2Nrc19hbmRfcmVzZXRzID0gdHJ1ZTsN
Ci0JcHJvYmVfZGF0YS5wcm9wZXJ0aWVzID0gRFdDM19ERUZBVUxUX1BST1BFUlRJRVM7DQotCXBy
b2JlX2RhdGEucHJvcGVydGllcy5za2lwX3BoeV9pbml0ID0gdHJ1ZTsNCisJcHJvYmVfZGF0YS5m
aXh1cF9wcm9wZXJ0aWVzID0gZHdjM19xY29tX2ZpeHVwX3Byb3BlcnRpZXM7DQogCXJldCA9IGR3
YzNfY29yZV9wcm9iZSgmcHJvYmVfZGF0YSk7DQogCWlmIChyZXQpICB7DQogCQlyZXQgPSBkZXZf
ZXJyX3Byb2JlKGRldiwgcmV0LCAiZmFpbGVkIHRvIHJlZ2lzdGVyIERXQzMgQ29yZVxuIik7DQpk
aWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvZHdjMy9kd2MzLXJvY2tjaGlwLmMgYi9kcml2ZXJzL3Vz
Yi9kd2MzL2R3YzMtcm9ja2NoaXAuYw0KaW5kZXggMjViZjI3OTRjMWZjLi5iN2VlODU5M2MwNzkg
MTAwNjQ0DQotLS0gYS9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtcm9ja2NoaXAuYw0KKysrIGIvZHJp
dmVycy91c2IvZHdjMy9kd2MzLXJvY2tjaGlwLmMNCkBAIC0xNDAsNyArMTQwLDYgQEAgc3RhdGlj
IGludCBkd2MzX3JvY2tjaGlwX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpDQog
DQogCXByb2JlX2RhdGEuZHdjID0gJmR3Y19yay0+ZHdjOw0KIAlwcm9iZV9kYXRhLnJlcyA9IHJl
czsNCi0JcHJvYmVfZGF0YS5wcm9wZXJ0aWVzID0gRFdDM19ERUZBVUxUX1BST1BFUlRJRVM7DQog
DQogCXJldHVybiBkd2MzX2NvcmVfcHJvYmUoJnByb2JlX2RhdGEpOw0KIH0NCmRpZmYgLS1naXQg
YS9kcml2ZXJzL3VzYi9kd2MzL2dsdWUuaCBiL2RyaXZlcnMvdXNiL2R3YzMvZ2x1ZS5oDQppbmRl
eCA2YzI3Y2VkYWRmNjYuLmEzYzhkMzM5ZjA1MCAxMDA2NDQNCi0tLSBhL2RyaXZlcnMvdXNiL2R3
YzMvZ2x1ZS5oDQorKysgYi9kcml2ZXJzL3VzYi9kd2MzL2dsdWUuaA0KQEAgLTksMTAgKzksNiBA
QA0KICNpbmNsdWRlIDxsaW51eC90eXBlcy5oPg0KICNpbmNsdWRlICJjb3JlLmgiDQogDQotI2Rl
ZmluZSBEV0MzX0RFRkFVTFRfUFJPUEVSVElFUyAoKHN0cnVjdCBkd2MzX3Byb3BlcnRpZXMpewkJ
XA0KLQkuZ3NidXNjZmcwX3JlcWluZm8gPSBEV0MzX0dTQlVTQ0ZHMF9SRVFJTkZPX1VOU1BFQ0lG
SUVELAlcDQotCX0pDQotDQogLyoqDQogICogZHdjM19wcm9iZV9kYXRhOiBJbml0aWFsaXphdGlv
biBwYXJhbWV0ZXJzIHBhc3NlZCB0byBkd2MzX2NvcmVfcHJvYmUoKQ0KICAqIEBkd2M6IFJlZmVy
ZW5jZSB0byBkd2MzIGNvbnRleHQgc3RydWN0dXJlDQpAQCAtMjEsMTQgKzE3LDE2IEBADQogICoJ
CWJlIGlnbm9yZWQgYnkgdGhlIERXQzMgY29yZSwgYXMgdGhleSBhcmUgbWFuYWdlZCBieSB0aGUg
Z2x1ZQ0KICAqIEBza2lwX2NvcmVfaW5pdF9tb2RlOiBTa2lwIHRoZSBmaW5hbCBpbml0aWFsaXph
dGlvbiBvZiB0aGUgdGFyZ2V0IG1vZGUsIGFzDQogICoJCWl0IG11c3QgYmUgbWFuYWdlZCBieSB0
aGUgZ2x1ZQ0KLSAqIEBwcm9wZXJ0aWVzOiBkd2MzIHNvZnR3YXJlIG1hbmFnZSBwcm9wZXJ0aWVz
DQorICogQGZpeHVwX3Byb3BlcnRpZXM6IG9wdGlvbmFsIGhvb2sgdG8gc2V0IG9yIG92ZXJyaWRl
IHByb3BlcnRpZXMgYWZ0ZXINCisgKgkJdGhlIGNvcmUgcmVhZHMgdGhlbSBmcm9tIERUDQogICov
DQogc3RydWN0IGR3YzNfcHJvYmVfZGF0YSB7DQogCXN0cnVjdCBkd2MzICpkd2M7DQogCXN0cnVj
dCByZXNvdXJjZSAqcmVzOw0KIAlib29sIGlnbm9yZV9jbG9ja3NfYW5kX3Jlc2V0czsNCiAJYm9v
bCBza2lwX2NvcmVfaW5pdF9tb2RlOw0KLQlzdHJ1Y3QgZHdjM19wcm9wZXJ0aWVzIHByb3BlcnRp
ZXM7DQorCXZvaWQgKCpmaXh1cF9wcm9wZXJ0aWVzKShzdHJ1Y3QgZHdjMyAqZHdjLA0KKwkJCQkg
c3RydWN0IGR3YzNfcHJvcGVydGllcyAqcHJvcHMpOw0KIH07DQogDQogLyoqDQoNCmJhc2UtY29t
bWl0OiA0MmFiMDJiODBmOGM2NzhlMTgyODhmODRiNmE3MjEwMmI2YmE4ZGZlDQotLSANCjIuNTMu
MA0K
