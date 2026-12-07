Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632705;
	b=SUmBEncr4OUn+4eJS+rnh/kIIr6RGlP1JiHxOOeNp6jtqvd1PVvAkIYl7DffXcZk/AsX
	 AMhGqJCl2MHiSPG0m41/U5oRPSG4aXqPZBGfJbWjyLRyK5eccdtlvdN2thO1OjQ3YcAYI
	 6Wc9admfHTUIg+y+m/yK08xN740p+iyiY/V9P27T0QD/OKN1rKr2Yde/zNCCt0VJ95KR2
	 3LnUka5XT23nBOY/dVxgbE4BiwAHQjpU1dRIcT19YveUAW9CkSQbzNhzjwtaA3FhuS15P
	 3VWYZpM9m1DDrDBcG6viHr+X1JNd24ulKtGZe3XTOtiNu9mxdi1dXB0AMCJrTr+yoOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632705;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=LzJbFz31chs0LquBpsWIUCvrxFEESQgNPdi4StFpQp8=;
	b=Ky6UG2QSkHptjb/Ewb+NDTJY3LH0DMo0jNqIfer1bxvR5dGNNtgRpcqMn/hJPwoBIk74
	 c5H2dXx0V1ppv43ClrZQdz1Xnto1Q1oOd6Gt+efuiGVg8UzQq1xGt8IJguCmFJHGxq6j5
	 CGY6+yOlrdiSDgzutLhzeoMWH0JNiLWw1bNpezhBwpCoCx13dy793Jqmqn6azYLf3RN/M
	 hRigIsSSTrpVKskTibbkaE4JRp6VmPeOyzgJ9YZsvBSVPGJejcDA/1GL+2LNW4jkZYqAg
	 gfY/7idfeREtKk8XI7Kn5lriVmPW34rgEJWj1/t591eBN4qfOb/fahA19HaAY5d2AIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=NOzyxmNE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.67
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012067.outbound.protection.outlook.com [52.101.66.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C85A606A699;
	Mon,  7 Dec 2026 08:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C85A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=NOzyxmNE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aiWe+CznPFkHsz6tinp2E9zwOmVDetLuE0FMT4j0cRTe54bVL3Vv1S/rNwBnFfYt39LnXQEKFaS3iOGCW1ADfZgWUEq7jV5dA5+9OZHs/5sZ9mw0hnOEDIiBSZ4w0UFXhNK19XoFl5LWU6t4uqPOD2JUOaGbaGFYSizLYf29Gdaw8pJo89k1YmGJlMXVtlseizIrAYn7yYNm1gqfiyATE3GdyHMH0EKUyYhwz1599wnVZwByE3+umTThrBUjGR9mHs8MFBnT9Gmnts1erq+FAAbKPhPBgaede+sArhcy9worPg4xO5JjFbsRubjJf5mVFcnM7+mIkOhPyu9ilLNnag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LzJbFz31chs0LquBpsWIUCvrxFEESQgNPdi4StFpQp8=;
 b=mHPZMlUu0DSLxQ8cwW9dB+tIWoyTjx36/Yd6uggkx5Sk/qkV2eSYEC6Cy9WQ/vvQm7e7BF9hchMWAbS+yQnq497d2jf6z1HLrXFsKDirzrviB4Qw8KtGJY0yOPveGqvgev0XXd3jW9IkeJv+ahlrpK16Mt0ZrSUGSgCiT7uPZX3187nMhd35Pw2+nqTgJlxEG1vL/qONKX7ZnMjN3ItkHUKPAD7mZoIuPp3TOKVon+jo2C6UWM7TJdUyj92l1LwTaVToDcpVeAEpkGetDcCz+1sJLOIKpkzKqjCOUln5KlPrKmv1zrb8GK/VDS5WneMRLXxk0MmWhqZE78E8A1Cu4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LzJbFz31chs0LquBpsWIUCvrxFEESQgNPdi4StFpQp8=;
 b=NOzyxmNEPbWLtSzEJaZXOPhB7p1SvDEHm3vci7hZ5jxw4c6OQPIxstFxjRzkJEXRe7aVzKP9uHGa+ZblQGG8yWXdHxInh87ARvJ4VFNodolOWfSuSbiydZv+lIutTBz65SqKqj7SBzMU5A55Fdv5qrpZt5FO13WT9e/JiZ4l328=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by AM7PR02MB6018.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 08:38:19 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:19 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:27 +0100
Subject: [PATCH 14/22] ARM: dts: samsung: exynos3250-artik5: fix multiline
 and comment spacing
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-14-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1138; i=henrik@grimler.se;
 h=from:subject:message-id; bh=MfzoInhWGOy5Xh27p/IPtXP3LxmiDBf3/wg7nw0I2E8=;
 b=owGbwMvMwMW4gT3Pk7swMZvxtFoSQ7ZYgdX57zMu6/i3MZxclDNz7iS2bP1v5gL3xdbNlG2cz
 Tbj3sXznYzGLAyMXAyyYoosOvWa66Z3yqdIrnx0FmYQKxPIFAYuTgGYSGoG+z/dCM8k5a59M3bH
 PPmrZjrRYc/LsJgpvFbWT/71PLxty1kafzVXv/aeW5+W1NPv3MuNVCS6g3bur+zt+F2Q3FiqrNa
 RnxadsqPRayJ7/Ixg7YjkuH0vNu+/39C4KNxLzrC8/WuXZnXPTG7Gxf3bH7+zkvSNz+bc3j1D9k
 fNsuPnIy2zWS8mFOetms7E7Mt70n46Q+hDVn75vskL5cw4TvlukDnmuvlg7Ou8yk8JPy79qDFT3
 O++sL+FQ0k2TaVlo80uqz8tE+IqV9Yv15g91+Z1Z8CRe9cDPTXn127fxsP1VPpxju/CFyr8H25+
 UhbnbmB8NFO3tOEm9wOemU/iIsp+Lr78MWvanPVBGzmjAA==
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: OL1P279CA0059.NORP279.PROD.OUTLOOK.COM
 (2603:10a6:e10:15::10) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|AM7PR02MB6018:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1a879019-eb2a-489c-bad8-6f2b05705b63
request-id: 5fc35223-cde2-438e-60be-08df543d721d
X-MS-Office365-Filtering-Correlation-Id: 5fc35223-cde2-438e-60be-08df543d721d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10067099003|261102123227099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	0xq5hyAwYvhILssDRF9WScb9gCJATbvskZWeL5lQz36Cal3PXqzcsUxM4Uc0RSrbmClPWQxGTOp+PI5d07uPCBYFuNVnikBejaj8ZSMllTOhLu/H8+VVtA4mmja8ZcSjtgkbyPAA8UwY7Mt2sdtz9lpKbWHjTBIKoGoy97GcYw9Emkk795P4UeIij3JrKm6T8wAhy1X/G5DhZQqh6BYkSRq2jwR8h/Fw7lT47R6GCfZhBgqXsAN9nnvxwQgDSbEv2rRpCp2SPYwTOwOqbrkD5bR4uBvSFWiQpgKnwwweDSejRYAHdQEMDw7Ym1nMI2cY0XNhIUnN6wFyj/N2BStlh3gPvqOi4YFXGYfDINMthdlTvgcIIgrpYW/ntFjnBYEvwoVoxAmJZwBc3WYC8Dyi2RCxXBBaz0SD5eTXj8WYv/U3cmrEiwvXWdN0xL9inTnZyGalXrVjpP6MdZxGwdYnQxgTrtyKJyPO6IwPXQCksWV9CT4Y0o6lzMXkAxCsMPTyyWSlAPBcxIRIghqEvSto2j5xEfhO53ElCKWguTDKLB3HPXkzf1p+n4oq8FHwNDQYRIaqY4gYCJT3HbMCenp+Txv21JpnB50wOTEjHK5PAwo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SGRHN3llbFB6Z2NYUlhwUGJMOGY3NTNmcG9ybjdLajlHS1VXbEoyTHB2TWp4?=
 =?utf-8?B?RUMrd2dtUGd3UldubUFlMWx1M0JUbFllcG9tVFdlSC9CdlpaNFdZbXVLQXNN?=
 =?utf-8?B?OEJIYjAweXdKazNwaS96SzBRZTloSnNiSERJSElMcFlOT0QvOTlkdEtTNkhS?=
 =?utf-8?B?L0RmVENWRFlJSlROUGRXZ3ZPSjJFWjJQRmtkbFd3TWFSZVJyNHN0S2VDS2VF?=
 =?utf-8?B?UnpFdXZyWG1LUnAwRmo0RmdhTE5BNlExRGdtZ05RT2NEanlUWnV5TFBvTjJm?=
 =?utf-8?B?WXdBK0xScVRqUlp1YnRSODZvQVZqMHNYeVdoSEpJaUFSNVN2WnFBeDFpQmox?=
 =?utf-8?B?Q0VCb05IQjEyRjFERTEzVVRiT0N3ZmFlcWJyNFRwKzB2R0FvdHVKYVRqMWdQ?=
 =?utf-8?B?eDhxYVhSZVNGUWphMjVDTlBYeDNwYTV4VDdmWHpXbXR1UzV6Y1BWUUpFR0pQ?=
 =?utf-8?B?bVRYL3EybmRjdVJ2UDdDaStrZG9CWU1NVi80cEdyWG1BZVVHV0N2Z0lBT3Fq?=
 =?utf-8?B?WEtDSUtpN3RuekZ2b3hpNjc5OHFjVWdJcGFGblhEWGExVG9MWm51bmJ4WWlj?=
 =?utf-8?B?bHBhRHFEeTAveHBLTzVBSVlJRVFxZnZPcWRrUEpIUndzRUQyZGVRL1drZ0dR?=
 =?utf-8?B?M3VQSGd3ZkpNanc2OXFYaGVjMlZvYWpaQjJSSjN1ekJYWkVCdGdkVjlycTZF?=
 =?utf-8?B?RC9OMjhGdm16Ujc0RzY3amxGdi9zWkhqQTM3VmRNTlJHdC9wbk1rVTZKOXo2?=
 =?utf-8?B?d0t2SFdXUG55UThFK25wVTRNMkpyTTdUY0M4cFVGb3ZtTXZUYmhnUkhHSHUr?=
 =?utf-8?B?R2REcWUxSEk3SUhtWCs5THFqaStteEkwOUhWVFpYZ2tDaHdDcGFMTE1UUHNl?=
 =?utf-8?B?Zlp6dXFZYmNNZklrV2ZMUytDbDE4WXVlc0tnNTJ6enYvTjdPdk1VRmNDMWk1?=
 =?utf-8?B?ZXZXQ2lOZGRJQ0JoUUt6RnBjSVEwbW00b2tTZEVQQjNZZFg2VUcxTFpHZjd2?=
 =?utf-8?B?NE5UaVVUTVRCRlNobFBBcEg4cUNMSitSd3NaczQ3SFBoT0Fzd2pXYTExdEdi?=
 =?utf-8?B?eUNTSXV0VEp2cGpEakVBZzl1aUFqTXFlLzZYRjM3T2JMYmlkR0k2TXcvZDhi?=
 =?utf-8?B?YjgrbEhKMCtZb1hpUUVxZGRpWmFEYjVybXIxVGR2RU8xRUxPVWZXUXpxMWJa?=
 =?utf-8?B?UVFoN3Q4K2pSdkdsR01MU0J1NmNDd1phVDdwN3h6WlhaMWVZbE9Qc1NYSksz?=
 =?utf-8?B?c01xSFdrK291WUdWZzUrTVprQmhUNE9mbGY3azZYT2tyd05pcjQrREFCaG9v?=
 =?utf-8?B?eEJLOFp3QTFyNnRLN0JPR3pkandYakMwZWRSTGRoK1h3K2FBQ3BNV0ZXVkkr?=
 =?utf-8?B?QjlwaXdKUjlLSE9pRUhoeENzZ3dCdGFqLzFzQmJpUThlV2VqOWJpQ0pLNWRa?=
 =?utf-8?B?ODkzRFNFazUwdi90WDlJVU01Z0lMdi9aTVB0NE9HV2p6eC9qMS9hNXRUczU5?=
 =?utf-8?B?bURDcEF2ZlBqQ2ZYelRuRXdET216NG9PaWQ3Y3RsQStORlEwUVlKYzJEaCsr?=
 =?utf-8?B?NEhELzlMMnQrZFN0cXNQMC9vNHZsc3Y3VGVkc1VsUzlzcWVBUUJGeGwyKzVG?=
 =?utf-8?B?V084N29zYklkRFJhZ3Z3cWlmSys3dXBDczBSS1dKUmgvVGszMktWdzcxRzg0?=
 =?utf-8?B?K2IwODVWM3FXL1pZOHJ0V3Y5cnM4N00zSTRjc0t6VWkwMVZuQkNqZkVtQVpX?=
 =?utf-8?B?OHJEZ2NiekZFT09qTG9YRTQ1ZFh4NEZaWXhoSmtwVW5OMkRQcCt6UW9vVTUv?=
 =?utf-8?B?RTA4TW9jV09wVGdKcXBVNmZwK3J5SXZackN6YjVDOVBZYUpteGdjcUtWaG1h?=
 =?utf-8?B?dDF2L3ZrcTJraWdndGFQWEsrK0VpcUhaVDArbGZ4dFgzMExUVHlDbUpyaW9D?=
 =?utf-8?B?OHRHRzBzTVp6dmVwUXF4RUUrWVRTMWs1YXZrQ2FlMlpSQVRSNGFTd0Y1RVJa?=
 =?utf-8?B?czVLTGZrRjhvUzFoSjViUHpqcmtJemlqNGVNOUFZNDNRQU1ZWFZrMjNzODV2?=
 =?utf-8?B?VVMvZ3NZY1BGcFo2eHcrR3B4WUEza0pYamxsaVNXVk94YmFHS0JaV2hXbTd0?=
 =?utf-8?B?d0E0TnFHWlZycTFVUzZBaHdIaU1TbzlmZnNTODlzb3R3bFM5MEtqTUJRZnRL?=
 =?utf-8?B?NytESTFWUDNwNC9SS0pjRVB1L3ZHTEUwb3NBcUlRWC84ODB2dXQrZVBTeUg3?=
 =?utf-8?B?SFFscXhnMFFPZVRJam9PV2J3Q1NrNC9sc2dsZ1FIZHJzNG92d2pkRG9MT1Mr?=
 =?utf-8?B?S2RuSTM1SzIxb0d1cVB6ZGxmTFdmdEhubzhrbSs1UGxac0NDbnZHZz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fc35223-cde2-438e-60be-08df543d721d
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:19.6610
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UtznxMzwItduyAdfDoi/YwwybFtgh0mHQWw8JYXoyVljAt99Hvtm2j604OfMViZfvBIb+oxJffI8JZHIwzM+Mg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR02MB6018

Align the multiline clock-output-names property to the first ", and
add a missing space in one of the comments. Both issues were found and
fixed by dtfmt: https://codeberg.org/whame/dtfmt

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
index 7b5939cc1d3f..b05ee1acab0e 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
@@ -94,7 +94,7 @@ s2mps14_osc: clocks {
 			compatible = "samsung,s2mps14-clk";
 			#clock-cells = <1>;
 			clock-output-names = "s2mps14_ap", "unused",
-				"s2mps14_bt";
+					     "s2mps14_bt";
 		};
 
 		regulators {
@@ -169,7 +169,7 @@ ldo8_reg: LDO8 {
 			};
 
 			ldo9_reg: LDO9 {
-				/* VDDQ_E86 ~ VDDQ_E105*/
+				/* VDDQ_E86 ~ VDDQ_E105 */
 				regulator-name = "VLDO9_1.2V";
 				regulator-min-microvolt = <1200000>;
 				regulator-max-microvolt = <1200000>;

-- 
2.43.0

