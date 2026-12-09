Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801663;
	b=NolpFh1ZFZx4eqmTMpMy1N8LKO/gtlh9q5BVWjV0iCtMfSQcaSK9WW5QMIUkQaVIIi+t
	 FoHx75qtJpGKGXpNt9UCUcla59Du0OWw+RW1r3TcpEfeV1hCJHu5pAA9JBE/k5PmqHy6r
	 1MuGdinbNMtfWp3qruA6Wu/7aanke5N5isJJPyyRH5Tv8+bALoZU1DzksSsGhqzbnF3UM
	 rTH9cXaovWaHQAB2nxIWDdz26no3m3gizza6QLJX8vWJFaR4E5MwkGr5F4411DtT7uVp8
	 8CMBtILOTsVzislwTWdEATUXP5EPLohnFkuob8e8WZmlkk4gtBVwGKcb7sml+uRnyzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801663;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=TmTRjB3ZVs4PMIJ3LSuqqhK+GCLhgWuRam2TDemkR94=;
	b=D2QmSQSXKq/T4MQb56XJyaUam/PQf5n4nXexn0EmTO0DXAcxSV2tXRsAqGopF1+oJ5hy
	 +w4nfBzx5VvygqoZhAMWpG/hYJu1n+v5nsewcnIY4aSWZuZ00ZnW9qRp5k0tytk0nlb4H
	 K3b/7sEFRpFljHpOEfDTsnLlnX0E1nIJQbzVkI8JkeBsPFy/mTDgomIpBJYoQ+ZJHJr6Z
	 Ad8odQb2U5J1MffD49ZrY11lsY4dhsuJDV868TwQ6zhlVeycZVbGj3+BZUDfCX6iKDC+v
	 dIkMLlRoahHxtRAz6doeiX0EAC2Ge7paq+5oGmBC4qcwKiHuiMs3nfS9IkLKSWH7ucA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=Nlr1xxJn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.1
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013001.outbound.protection.outlook.com [52.101.83.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3C6606A31D;
	Wed,  9 Dec 2026 07:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B3C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=Nlr1xxJn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UXZNhu60kblsROilFhbLv79EfwzHCCK2LvS0bcx+xARS37ZmSt60rFexM7+/AuXg//Lb1PFjkorEKaIZWdodCseAQ9hYslviqSXKWGtjBc+3uI+ZwlvFXPrn0UfK0FMPhepW6d+I0ghLP+p2NA6kGD11eJlReDBVzttG4y8+HI7msScpjVRWL4zDb6ifx8pqHEjH0PJg5sllJdatZfw1gpGtX6js0VtdZbt4yRD3H7sChwR5sSeBf8RZO1OKcZOMjg5PG2kuXkRXV8Jt8DMNe4tAb8AnwunKYtT2D2FqVEuqagaz8qUwqDhM5xYhULl1bgqJV75O0OCHRgXOU/BaUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TmTRjB3ZVs4PMIJ3LSuqqhK+GCLhgWuRam2TDemkR94=;
 b=vf3xy7lZYPvj0+IXKSgnOsa1mOzCu5ERNQ1+QwndzZgRwtIxZhiuulDpkMfms/4riyd/ZrS7J6E3Ob/QuD0QgmVdGi6FItNLM7kiJusWHBPkzHSGjNE21rP+v4TAeRReh5wwTCvyZE0YmAAx/FYEd3VSmcSzF2fJI8x99m25JsumeDHXu3g18ZcD/ZMzFsR6kxtpENgFcHKzbsGA6b09r0gIUPkro4QzLyrNmshrenjWeMGl2ryol8AgTd11NjUbUHMEQd6gJ732ez07MkipUCgrkyaktOlHZtsbRfFyvg9UXXtq3GS7bQTOnSHK5TvVf/BOn/M8x1erXX3kto2R0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TmTRjB3ZVs4PMIJ3LSuqqhK+GCLhgWuRam2TDemkR94=;
 b=Nlr1xxJnxMzSP0W2EhBCpJtHrqKwU7JdgWEdBzoTsiv1mJGNfmikvvVtnVmLJLP1vZ1fy+noUT5l7RFm4ojEeoaBjWXzpQRIAvV8obwCrwAigY6TmnLSMWjzH10byadc9xurH+Vq/cswpMpUojBBBROXP/b8D3MI8nBGGiw5uzs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DB9PR02MB6875.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:18 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:18 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Subject: [PATCH v2 00/22] ARM: dts: samsung: exynos3250: cleanup dtses with
 dt-check-style
Date: Wed, 09 Dec 2026 08:33:03 +0100
Message-Id: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADAEGWsC/3WNOw6DMBAFr4JcZyN7LUySintEFGA24AgMWgMCI
 e4ePnXKkd6bWUUgdhTEK1oF0+SC6/wOeIuErXNfEbhyZ4ESjVIyAZoX3wXIuQXbUO7HHgEfT5S
 6iGOjtNifPdPHzaf1nV0cxuJLdjhUx6J2Yeh4ObOTOnZXAf8UJgUSykRqa0gZsjqt2LUN8T2Qy
 LZt+wHFM+LZyQAAAA==
X-Change-ID: 20261107-exynos-arm-cleanup2-289203b55613
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3718; i=henrik@grimler.se;
 h=from:subject:message-id; bh=rZcJH8dlImfM5dMVb8AlXpKl9MKDibTgCkWJi+AMxRI=;
 b=owGbwMvMwMW4gT3Pk7swMZvxtFoSQ7Yki8+VlxJsFxN8j7XpJHy8VPFmDmPJOjX3LqFtfyQsF
 nz5VZvUyWjMwsDIxSArpsiiU6+5bnqnfIrkykdnYQaxMoFMYeDiFICJlCSx/xVsNf6Qm1Cq4Kd/
 qqfl3f+Y01rzPmz23PXrrvoCjTTneflKv41CjDienT8yVbbEsC9sXmFrxuutPy4p6OoeaNu5bGW
 GUX+E66r2wze4E4tfbGzlLJ7YMaNRocEu/0WC+wPF2d6lnvH+ptNmZP78anPfer6T4jWflM3Xpj
 hcNO2aGHRD8Zub53nj1g8JWW//92fXnb3C/JTZzcKcdUlth3HeUkNFy5BlCnNFLGQ+uIpq3Svd/
 r9AfG+VrRdD0klhzoxMhb27932KdvKKcmbcp/6jzi6OgdHwWgbHzlMhh3M0rfo2zH0V4GlRlKSi
 f36SdKShVa6dsMZslR+Jf89E2jrEcJx5vqIxuszKwQUA
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0064.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:8::26) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DB9PR02MB6875:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1f6f7851-a0de-47c7-94e3-12dff576ca6b
request-id: 892691a4-a287-450d-9558-08df55c6d505
X-MS-Office365-Filtering-Correlation-Id: 892691a4-a287-450d-9558-08df55c6d505
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|7416014|23010399003|11063799006|261021123027099003|261021121427099003|261009223027099003|18002099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Tio6yfFtaiB2ZLF9XOAFCNd/hlE3sAi0lm06TMEZHDY+v00Td+1MIgtnGfAC/X8jrsxv4/+/rsgLTNIpXLq1NF5+bSqu5Yn2vIETk+UUzpGNNHSrBMCXf3xq7RNSq6VAfYoZdB99cY56yQav00OxouMYb1l/1OL0pBdmJRUZJMR8ZNVR1CIw+ScBArug8lfIBJCSW2BSbssSwl9RRmlYs2iEu7A4csMx/c+2Z3TwIQIERKDt6/O3MPuDo676If9NCAJrCCe0A8xCuzqX0Gqv88n4kCRaj6dz/2SiscHx3x828/boHhMK0NTOoNd6mSP/B496DF5QyOZYTuSO35IkCM/OIwH3wdz2lsznYz9kpFrOr7KfZZlhKh5iLmpEqvk2uXbaOM5doIY4crD011gZa1EcBijv5Upbctq+wWnMTyYYObvyHhtNj2Yv8rMrV8BzDrc+nbHwRkxRFRYSUkYH4Jub0RipY1zGH7bBTMiYiTdAAom5YT3m4jo+dHs7epJP3k98LaTO83681CEv9taOQ8FUn7DOVYS+BLX4ej+z24xKI3GJNF32Vj41tzMcbnQZKe2c3oKJahAE+MwuDmu6liFYUzhscQzqkLqBVNX6sJwUA/Uyf+LzXwkRDtMskK8W
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(7416014)(23010399003)(11063799006)(261021123027099003)(261021121427099003)(261009223027099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?czlIdFFyZk80M1psT3Y5UlhUeGpCaFVEMVJ3aXM3M21wU1VveXZJWWVjNG9G?=
 =?utf-8?B?VXJiemk0aVlqSkt4dk53cHV5WTRuTWNLU0dWT3RxU3NLSHhwc3RQRHdCT2gr?=
 =?utf-8?B?RUsvaGlrRVNWRXVHOFZVNHgzMkxVUitjUDU0eDREZnM0TW9FTGQxWlpRVmRQ?=
 =?utf-8?B?RmJxd0NJUUR0YmFMUXZ4Q2dTa093QjJhSTNEZzVLN00wSXg0WVR6TkxReGxs?=
 =?utf-8?B?Vk9BeHNOS2VXOUFwanNTT0xkSWxDL2ZxZE9ZQXdmRHRCTHJ0MGN4Z1NDZWor?=
 =?utf-8?B?b20zbUVHME9YZ0M0em9wTkUxZkx4ZlY0aXdQQ29FM09lL0wwR0RFMUE4VkJm?=
 =?utf-8?B?dElTSWhTVlZsVHJxSE04clZnTFJtMnBybkdXZ0d5UjRqL0pCcEllQkJ1bDJC?=
 =?utf-8?B?L0QrWXF1clAxVDVPZEtFTDhQVTFQWUJYclJqUzJPdlk3SXVwakJGWXhTRFBY?=
 =?utf-8?B?NGxpUFNlWGlhTlEwcjQxb1p6Q0dxdFc2SUg3MlZXd2xBbzR0WkhldEMvcWRP?=
 =?utf-8?B?STZ1Q29MeU5jMkFPRGJ2YTRmbytyTS9QWW5iMTZ6MGorQndMV0c0YWd4eXFS?=
 =?utf-8?B?Z0FHN2MyV2tPdHIzSDB5c2R1Q0s3UU51cFo2M20wM2NvNitURDRQOHBlc0JK?=
 =?utf-8?B?VDZ3ams2ZE1GOTB2RkpkTzNDTTAxMzZKMXBNMDBiUlhJcW9oSlVHZ1E1UUVq?=
 =?utf-8?B?MW1SSGhhUnM3SEZlaC9Jb2d0ekRnU09XbitkNmhTUmpEck1Sb1FqaHFmOFJr?=
 =?utf-8?B?Z25xSm15MmM1L0loL2RvUVkxQ25XWWtTaWxFRW1aeERhY2FEQzI4MHVRU0xr?=
 =?utf-8?B?UzlaVkdkVGUyeHdUYmlMVG05czFIUWcremp1TWhGUFFyYWttWFYzM2FqVEdm?=
 =?utf-8?B?ZHhnKytnNXZFam5aNlV5ZHdqMkRPdGRqUVhGRFRSc09VNWZOdS9pU0dFMXFZ?=
 =?utf-8?B?ZFBCZVhiZUFuQkdpdzZHQTdCRXlxVTNWdFlTNk02NXpKUmZUN0ZFNFZlN1d2?=
 =?utf-8?B?d0xtemY5czJrVkJIaC9jTjZabENqYTBqNk5LV3ZsdmR4SXBGTThaV3NzNTVW?=
 =?utf-8?B?NkRZWHhGSDZoVTRwMUV1WG9LblYwcmY5OUdsemlNK01XTjN6cU55ZUN0UzZo?=
 =?utf-8?B?QkswSU9COTF0b2JzM01ueFQzMWJBV2lsS3NEZHl1dHZQNE11aVBnOVZ2U1hs?=
 =?utf-8?B?cXdUb05hQWdjZ1JuS0NJR1VrNmxSbDV1Qy9QY0VPZEU2Y0liTUR0Sk4zVGtB?=
 =?utf-8?B?ZXlSTVpETzl6VHpSeHdvOVR6SEFzckJpYkFLWVRjNDhVUzFaZEFTUWV5NmUy?=
 =?utf-8?B?TU5kdVNGcnVGMHIrOHpWTk5Fc0YrL0hxLy9jaXJvdkRqT29Dak43enBVazRQ?=
 =?utf-8?B?SXR6Y3l1K3czZ01UUE1EazN3N0phemx1UnlOM2d1WGFQVVJqVmlOU1hadlU5?=
 =?utf-8?B?NEJMNzlyOG9JQkVlbTVUQVdBMWxDYVNVczU4b1NPdk9vekswRVd0TDlWS0xs?=
 =?utf-8?B?TXE2dUxFM1g2L1VBNzVNK2ROYzU4R0RzeEVPK2ZxS3VVVUJ6MGJTNTVjZHhz?=
 =?utf-8?B?U1RTVkh1TGR3R2ZVa0tYMGkrSElrQithckNJWDBKVzJNdHZ6d3lrT2RXU3VS?=
 =?utf-8?B?V29VMklyYU9tMzR2ZWkvU2MyM3JCdlF2QUhuYXJsNGFOUVJaQXNyZE1rdWZM?=
 =?utf-8?B?NmhXOHhHdWNvS0Zrd0g3UzZ6aEtuaFRleWIxVUg4djdOeStESW1lNncwQU1W?=
 =?utf-8?B?YlEwMnlZaWRaTVFqV1h5YmJlUkVlRE5BeHBaYXA5K2dvVEJJZTBxRUNOUU9G?=
 =?utf-8?B?dVB0OUYvVDJRMkpUSytxME9XYlo2L2lXNHY5emJkZDNxMlozMnBUa3RjUWZp?=
 =?utf-8?B?bFIxcTI4THNrV0NoWll1UldBbUZkTzY2RXRmT0VPMitVOVdDeEJuQVIwTHVK?=
 =?utf-8?B?Rmx1aGYvcFY1WXI3cHlpT2dkblo1QXRIMFRkL3M0dW5JcTc0SVNraHRqWjdQ?=
 =?utf-8?B?eEZTN2cybnUySlE0Vk1rSXMrbVVwU3BnMytXNTJySHVxU1B1QWcraVhwL0R3?=
 =?utf-8?B?SkI4ZldvaUNSZTc1c0hKYS9ORUY3VjVLU05ITlZiUlY4N05aaktGcGVKQmQ5?=
 =?utf-8?B?MWNFdGJkeTdSS0hWMis2UkFsTlhjNnJTZ040blNMeEN2M09JeUFrV2hlcmEx?=
 =?utf-8?B?VW82NU1MUGN0a1Z1UWJNUEM1bkhFUzVJaXVGTmRQMjFsOTduQjM3ck56N0lZ?=
 =?utf-8?B?SDBjVVlaKzc2QkhnMWVDQW9HbFI3eXFaZkU2WUcySjdtODd2MjRXWWhzaWdE?=
 =?utf-8?B?UXZ2T3Z6Y2p3ZDQrSjBCZ2I3aUc1ZTUxenU1d2pwY25vV1ROVFViQT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 892691a4-a287-450d-9558-08df55c6d505
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:18.0240
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DyfbGWOiKeEajt58HNiTrK5A3wbgHHnidnrZ5h+Gs7CFbpvBm5xwzEd3dari1JwjATMYx8GWCRp9rPli5+j8iQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR02MB6875

Sort properties, nodes, and make sure multiline properties are
aligned, to make the devicetrees easier to follow. Only remaining
warnings for the exynos3250* files when running dt-check-style in
strict mode are the ones about node names using discouraged style,
like:

  samsung/exynos3250-rinato.dts:101: [node-name] node name "LDO2" is using discouraged style
  samsung/exynos3250-rinato.dts:107: [node-name] node name "SAFEOUT" is using discouraged style
  samsung/exynos3250-rinato.dts:238: [property-name] property name "vusb_d-supply" is using discouraged style

Series has been (sanity-)tested on exynos3250-rinato. I cannot see any
new issues in dmesg after applying the series.

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
Changes in v2:
- Fix comments from Sashiko:
  - Add opp-shared to cpu operating-points table, since both cpu cores
    use the same table (patch 1)
  - Fix copy paste error in commit message of patch 15: rinato -> artik5
  - Clarify commit messages of patch 4, 9, 13, 18, 21 (not all
    properties are alphabetically sorted)
- Link to v1: https://patch.msgid.link/20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Peter Griffin <peter.griffin@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-samsung-soc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Henrik Grimler (22):
      ARM: dts: samsung: exynos3250: use operating-points-v2
      ARM: dts: samsung: exynos3250: fix alignment of multiline properties
      ARM: dts: samsung: exynos3250: add blank lines to nodes
      ARM: dts: samsung: exynos3250: sort properties
      ARM: dts: samsung: exynos3250: sort all nodes
      ARM: dts: samsung: exynos3250-pinctrl: align multiline properties
      ARM: dts: samsung: exynos3250-pinctrl: sort all nodes alphabetically
      ARM: dts: samsung: exynos3250-rinato: add newlines where applicable
      ARM: dts: samsung: exynos3250-rinato: sort properties
      ARM: dts: samsung: exynos3250-rinato: align multiline properties
      ARM: dts: samsung: exynos3250-rinato: sort all nodes
      ARM: dts: samsung: exynos3250-artik5: add blank lines where applicable
      ARM: dts: samsung: exynos3250-artik5: sort properties
      ARM: dts: samsung: exynos3250-artik5: fix multiline and comment spacing
      ARM: dts: samsung: exynos3250-artik5: sort all nodes
      ARM: dts: samsung: exynos3250-artik5-eval: align multiline property
      ARM: dts: samsung: exynos3250-artik5-eval: add blank line before status
      ARM: dts: samsung: exynos3250-artik5-eval: sort properties
      ARM: dts: samsung: exynos3250-monk: align multiline properties
      ARM: dts: samsung: exynos3250-monk: add blank lines where applicable
      ARM: dts: samsung: exynos3250-monk: sort properties
      ARM: dts: samsung: exynos3250-monk: sort all nodes

 .../boot/dts/samsung/exynos3250-artik5-eval.dts    |  12 +-
 arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi   | 141 ++++---
 arch/arm/boot/dts/samsung/exynos3250-monk.dts      | 161 ++++----
 arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi  | 270 ++++++------
 arch/arm/boot/dts/samsung/exynos3250-rinato.dts    | 216 +++++-----
 arch/arm/boot/dts/samsung/exynos3250.dtsi          | 460 +++++++++++++--------
 6 files changed, 700 insertions(+), 560 deletions(-)
---
base-commit: 601999d004ea467bac8f29196df8af296b08564a
change-id: 20261107-exynos-arm-cleanup2-289203b55613

Best regards,
--  
Henrik Grimler <henrik@grimler.se>

