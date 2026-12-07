Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632716;
	b=GtR7sqAGktgOGyhbccwEZ2Pr20uhFrp0o0tmnxdGDA2s8F+9ranHS0knGUAg5t5IoKYC
	 RCD6Q2S7pgIH9a2X2pshNOAKcUKCH/tJTr7yf8E1AKIkjEeIK3DnCUx2mHD2Oz024L/vR
	 iBBtxGYCnB3tLyHeNaTcrO730GsTXHi+egE0DOaWXGmYj8AP1RcoZyaepMaZAVVpzeoUr
	 yX3CdikPUwiQnfbT8hrwAYwAIpgABZ2yJlNnydK8pLbDCsUsig7ZJb/SNfMDMWS5QKT9M
	 rV0Nb8Af+JrSCgEH2/0umsS0TXt9nExEUH7OEkoysK+KNDBI7SIJ4LafRh6hV+U0qkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632716;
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
	bh=gSB5MJFAGW67e7b162FrgJNy8vyvcrSnjJWI3zBECt0=;
	b=KZUgEGE2wGpuZAwj10q311L6P5mLSnN84vt9tLMD0sP5/bfIertZr1MVRODw9F5oMOFi
	 8rziL+YQVg/Qs6XwsjrVxVZrjaeC0KQhwuukJPNFcNXL/iln/ji1hwFgOYLPRUH/rU4/F
	 ciGNO8eaCw7rxoODNWSh4CzRrzLwx7G0Lp9WPavgUXs4glEOr3LsMVrfSLKOTCg0aK5sY
	 KdR5UE0JBUoGWcDnZ1UHL05KBLuaiL1W8VrDQU8qydd2F1DItxen8mqFLNswx1Df3CfM9
	 6/Zs/+3rge9FOO4PxAzykxoo7QD+Kms+CaHF+D3rY+uBRhiXiVNpPk1h+/WlE56CMRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=e0SkCKGw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.30
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011030.outbound.protection.outlook.com [52.101.70.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FE2606A688;
	Mon,  7 Dec 2026 08:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9FE2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=e0SkCKGw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IM/BfHgg/BCHJWRjhJ1oNfOFovK+3332clgQF+w8ND423jZ9D6uD/hckpcQu4e0XPC2L7ZjtaQONvEs8A/aIjB8hIw2zS7EnMQmcZbzqKvp6oecIb03ve8jOkFClAgNEkPkCzFMa4Ly37k3Due9k00Wx5V3EznXpTdeOgF7lGNAfBw25B2tA7ZudT+0uGAPXLvd2MREiqnPo5hrII6DGhT5rNnTGSuRa3qeZQCb0JudUhQVkYDGI+0nr8ylrs+wMxGpcM9/kzpmzekHgXg5AuC2bCAn3peh974bgFV5fk/SwzD/wnrpsvn5TMx/VZk37FW1WihiMmJswClwr8p3NYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gSB5MJFAGW67e7b162FrgJNy8vyvcrSnjJWI3zBECt0=;
 b=hSHiuvt62uy4oI7GN7ZFD6vbZ8SX99886a2iRCkGb4Nlh7dhJ9EEoB1+NuLYMM66aFitPKbOVMeonRUT+x2Bq3Ds25NUUKlOj8K4Cdt+moBwgIXzJ76ZH+ivg2lvzZ0/rV2mzDSguZNRoDKWK3jrKcpi2Xpl6+p7gzwek3X558R/zkr0ISmXgwYqiAcDrzXPGF5NAve4MNRpk2a/MwsayMyaThqn2+qYFL81MnTA9jJvqAQUdCOS1O2zw9rL8/+TuM972ZldXws31tdpbu3Mx6oWcAfnqC/cQknzFt4LXpV6EPEgLcy24FkjRKZEiz4axKtgC2OI+5OkZYGcsBQkrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gSB5MJFAGW67e7b162FrgJNy8vyvcrSnjJWI3zBECt0=;
 b=e0SkCKGwygLaiKAaGMXmy3RPbyOG4tMNBHkjsnKu8j1m9ckg7DRFv/j62oBH7W4SRRBqJqC5ZnyHMf1l0IMJdPa/CRUFrezQpFFwa48rn7r1QocVgNhunUlrwIhqOLdUrIGtROXV0c4l58HjWqDuAyumwLsl1tLrLhlDpbwzpLs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by AS8PR02MB9505.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 08:38:33 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:33 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:35 +0100
Subject: [PATCH 22/22] ARM: dts: samsung: exynos3250-monk: sort all nodes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-22-d703c6e16ec3@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5480; i=henrik@grimler.se;
 h=from:subject:message-id; bh=e/IihZYe3EcTYxK/NC1VhPQmcI3scCL+kPq3kLnqaaY=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnBTDuDArkAngN/Ii01BBL0HVeQfpCKKAOxOv
 XUb/qSrA0+JATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwUwAKCRCwB25JC3Fh
 a4D3B/9odzjDDMUBAG77ogslcB2G9TYmYJD0GULPjJ8hHZo7tUFNQGrJzhPSTkQRfB0H3z35L5R
 Z1FnLPccyWsQBBOCoOK3Bu4BuAHJymssIRPp+HtXYcrPGHJrN3z0DWzco/jOirAulG8tEot7e8V
 RREWXNefQ5F7qjxwwgVlG2J1lCIL0ZqupRMuLUkfdw6lwSm5fp5K6ovdt4lrbmtOlT1NuC32uJC
 rA55CSVnlJLywsntyJ2i1hLMfTnnPgRuos29OSi8LKmRAgEIjZiH/TSILOimLciLrhlvpfSNhrQ
 bwKO+3zTsGY0tcO1EaJq4iFDQBNsiwPPZvEuFOVeq0kp33i0
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GV2PEPF0004816F.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::49b) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|AS8PR02MB9505:EE_
X-MS-PublicTrafficType: Email
client-request-id: 94e490ab-705e-4c4f-be93-4198a1647f91
request-id: c095c97d-ed82-4a4e-7e0b-08df543d7a2f
X-MS-Office365-Filtering-Correlation-Id: c095c97d-ed82-4a4e-7e0b-08df543d7a2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|18002099003|10067099003|56012099006|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	+O0yRXCqcitG3Q53PkjUd4sY//64B9rvyfxo+ZR2X7+m3XauLJYOtgRAaWrKqcu7MocpC3gUq0yPfIWKMbaFUD0MRfE6OxMIjqXuBZazGN89sS1xpY3baJB8rX/bWfv5FklMaszacqNqRr4nRPfsRExM5NK9wRV+HUj+ylNfYNPkD1IIjFTba/G46qasuxnRDJHcnxOAV7HUyA3WKQiP3AMJzhmeyNK6N2xPlPKx1V/0z8a02fFSV7E1fSAr3ooQbt++/jR2lNNlejJlQpVmbY5bELF6SwQa6Q5Yz7sJu1MiOnXNNBJ/2k+PWnZ/L69pyWUV/0qfatloUI/8GVJLljbWat9AR8U30ankJEcmYJcuOLmXtfApIE8L55gOnZhXeKFz0YXiGNBWlL1vT5K46JOiSGsxDqb7vLgfeRsXjHD1cmY9Fe/kl6c3AgAHnj66S+yPkcZVBvQhk+ukw9QPplgiJNSiGUykMVctmtkYyUOjed/DaXfR+NEmJlysvBYrfGUwVJOua9iraxkB65YZqjsukDpo443uuWAHMKWGscxawXoMPcVOOcD2No+rcoysBawF32YIg4PZfSDTZ5dWgbfZznV/dS8QcN5P57qZcRikQ7okOEh8N0bj7/qFva1z2hjHV9TKzksXJNBW7eBLXUbOO+ucWmwXZmBwFcq2nL4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cUtSaWdZK29wRUJmTnpxSERyV3FJTkU2a2NyS0FkamdoVm5ONWsvMXB6eFVa?=
 =?utf-8?B?cUxjVEo4b3diK2ZHTU9BYjdpc0NDdzFhVWMrbGVMa2pTOVQ2end1M0ZMa3oz?=
 =?utf-8?B?amkrNGNpNVplM0kwMXVCZGdWWDdieHdmbmtleUV4MzhDd00yelJ2ZWNCUGpx?=
 =?utf-8?B?TWJvOUJmSUhvKzRySlhVSExvTDU3Q21jblZ5T0M0Y20wbzhSSi81S0ZSaWs2?=
 =?utf-8?B?eFZCSzB1cWNnR1paL1hMSGh4Q1lWclFjR0loU2RPV1NubmZUVnVqNlQzZFR3?=
 =?utf-8?B?K0pzM1JZeEhXSnFkc2JaOFNUaWpKOVlQT1g0aVd6MXVWd3JIRU00UldyVGFy?=
 =?utf-8?B?WHY3Q2pkUFljT0k5T2E4WnZSbVBRWno1RkRhdFZ5WUpNT1puR1JweWUwSDhH?=
 =?utf-8?B?djZsdHZRQm1WUHB1QTVNOFowNTVzVFlkNmQ0dUN6bkdiU0pnOUpqMXY1ZTZN?=
 =?utf-8?B?a0pIa3MwdDZwdTBWVUFJaTF2MFVyMG5ETm11OHlxSmsvb2Q4VDFRbys2SWRP?=
 =?utf-8?B?MCs0eU1NZTd1Q1l2RGovNzF1K0Q4VTNUOGlVUTVkM3RSV01QbFJuWUNtYzZq?=
 =?utf-8?B?RktDRXRlVFBKeENxMmdSVVhYcXpObXhhUFJBK2dpL3lDRmRRQlpoZnplSEE1?=
 =?utf-8?B?WUswZUtxNlpDV0tCdEdPVURvYjhFUlgyZStrUHZlUW1Rdi8rZmV4cDNadFFu?=
 =?utf-8?B?cVZMVDlSMUs5SXNnb1RWUFhSYmpYMUpRTFdhdEN2cjZ3SVdLZDZuWkZ4N0l6?=
 =?utf-8?B?TGJSem9BWXcyL1g0WjA3WFhqUmNFSTk5dlNmMVVlRmRlWUdYVXdRMTEyVTZ6?=
 =?utf-8?B?QUNSY29oUk5XTkp1amlWdWppeTBnaXhPa1FxbFhnYU9rM3hQc2pXeFFNSVg3?=
 =?utf-8?B?U3pldEM3dURFcFhhQjU4VUdwbmtaT0E1LzlRTnpnQml1S0g2bVJQTDZYeVBD?=
 =?utf-8?B?N1RHeTdUbk90MVhlNmdpc2h3MFk5THRPdTVqNE82SEhjalBYTzFrTkNKSklu?=
 =?utf-8?B?eUwrcU56b1JSRU9wU1c2TndKYUZ2YTd6a1lXaExMRjRFVmFtSzJkalVYa2xS?=
 =?utf-8?B?Vm9ETjJRTzF4Z0RQV0ZzVEY5c3I5aUEzR0FxbExDNVMwK1JoZW5WR1Y2Ky9T?=
 =?utf-8?B?U1lsYlc4YmxBcG5vdEpHbWNVU29FbFVHcHpHaDduVzlHa0pEd1VBeU9MOFdh?=
 =?utf-8?B?VWJCdGpXMStkK09XWEF2THhQbFFrZEh2VzdsRnlIaXpSWGRHV2VndDFPOVJ4?=
 =?utf-8?B?UC9oNkRxQXdXM0hOZGwxTll3V1h6RGNPcElYNWQybkcvcWQrQy9ncUlGcGIw?=
 =?utf-8?B?YWxIMWhSNHNEL0wyUWRtZnpNWXdieHY2QlRvOVlWWEt4S015NEdqVXhQOGcx?=
 =?utf-8?B?Um5sek01dnlaTm9WVHIwdVVJMUd6MHhEU0o0MUM2c2lUdWdLekNLc0lBby9w?=
 =?utf-8?B?dU9uZmlkV0VNekw5K2J0Q2ZqenhLeDFtZzFwMzNveFVGTDJqVVJMMk1HT3gz?=
 =?utf-8?B?TmZTdURIWEF0SmpKNGVnb1hYZUZVejRxaEhTT2JvT21lNDlsZHNzQTVMUkNn?=
 =?utf-8?B?RjNlS3lQaTlNQ3d4dWppcm5rNGtKYlJUWEVjMjY4Z0U0dGw3QTlpWXBkNXA4?=
 =?utf-8?B?WlFRL3QyaGtscHJsaFVGS0hxbW0xeGR5emFQbW1sNjVGdE41ZjUrZ3Zpb2NY?=
 =?utf-8?B?cVBvZGU5OUdnQTVSNFNycEVSdnpsWCtPcFpURGxPMk9qZVBwL3hyU0cwbDBn?=
 =?utf-8?B?QW1IQ2YzUUVCT09iZmxYR2lXUENoMXQ3V3BsZnBzSTNKZDd3aFNybjVZeU0z?=
 =?utf-8?B?VVhadkFhWmVxbEVxS1lkeFVYcTIwN0QvUDgvTXliZlE0TGJmNnZBZllzb1lt?=
 =?utf-8?B?QmplVGNrMnhIdVZlUVV5enFIS0JqS2ZwVkc1VjhWRytqQ2JLekRzVGR2YU41?=
 =?utf-8?B?Yk95b3REWWNzbVN1Wjhwc25PQjFBUlRNaWdRWTQzS3VQamdEWmFUNVdpZlh3?=
 =?utf-8?B?SFdlMCtITDBwaHUwMUZSUTlVcmJrZldjbW9WVUNoSkdKZE5WN3k1M3ZJTG1s?=
 =?utf-8?B?YkphVERySllVTjc5elIwNXdyMXJQUW9ReFdzUVFrWThwdkZ2YXdYWCtyMkhB?=
 =?utf-8?B?SmZmNzgyU0h5RUF4VEk4TW4zV0srYVkvZHhncWExSkdkSFZuaXBCbExiOTVI?=
 =?utf-8?B?K2M2ZTUwNTNmUXZIUnNPWklGeU5oSzd2d3UveWVEVGtoVEtjWHpjOVcwN0Zj?=
 =?utf-8?B?cWVObGxKZ3V4Tm14Rm5EMGo2M1RyTUtidldDaG42bUM2aWUrTTVMNW9DNUlp?=
 =?utf-8?B?SE44MjlwSnI0Tnl0bkx5azlIWC9jRGdGaTFlTGw1YzZnSXVDZ2lIZz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c095c97d-ed82-4a4e-7e0b-08df543d7a2f
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:33.2308
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eU8p0G124LVCGLzutpGq7STMj6QNCYqyU0urg44kS238mVLZ5Da82xGl+QY3r+wmwgps0FQiZXDhReVh3hv7Dg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB9505

Nodes should be sorted by reg address, or alphabetically by name in
the absence of a reg. Move around monk's nodes to achieve it. Fixes
warnings from dt-check-style in strict mode like:

  samsung/exynos3250-monk.dts:33: [child-name-order] child node 'firmware' out of name order
  samsung/exynos3250-monk.dts:59: [child-name-order] child node 'i2c-8' out of name order

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-monk.dts | 128 +++++++++++++-------------
 1 file changed, 64 insertions(+), 64 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-monk.dts b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
index d4b6dd26c2aa..ceb6e07fb1f8 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-monk.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
@@ -25,11 +25,6 @@ aliases {
 		mmc0 = &mshc_0;
 	};
 
-	memory@40000000 {
-		device_type = "memory";
-		reg = <0x40000000 0x1ff00000>;
-	};
-
 	firmware@205f000 {
 		compatible = "samsung,secure-firmware";
 		reg = <0x0205f000 0x1000>;
@@ -47,13 +42,11 @@ power-key {
 		};
 	};
 
-	vemmc_reg: voltage-regulator-0 {
-		compatible = "regulator-fixed";
-		regulator-name = "V_EMMC_2.8V-fixed";
-		regulator-min-microvolt = <2800000>;
-		regulator-max-microvolt = <2800000>;
-		gpio = <&gpk0 2 GPIO_ACTIVE_HIGH>;
-		enable-active-high;
+	haptics {
+		compatible = "regulator-haptic";
+		haptic-supply = <&motor_reg>;
+		min-microvolt = <1100000>;
+		max-microvolt = <2700000>;
 	};
 
 	i2c_max77836: i2c-8 {
@@ -70,6 +63,15 @@ max77836: pmic@25 {
 			interrupts = <5 IRQ_TYPE_NONE>;
 			wakeup-source;
 
+			charger {
+				compatible = "maxim,max77836-charger";
+
+				maxim,constant-uvolt = <4350000>;
+				maxim,fast-charge-uamp = <225000>;
+				maxim,eoc-uamp = <7500>;
+				maxim,ovp-uvolt = <6500000>;
+			};
+
 			extcon {
 				compatible = "maxim,max77836-muic";
 			};
@@ -77,10 +79,6 @@ extcon {
 			regulators {
 				compatible = "maxim,max77836-regulator";
 
-				safeout_reg: SAFEOUT {
-					regulator-name = "SAFEOUT";
-				};
-
 				charger_reg: CHARGER {
 					regulator-name = "CHARGER";
 					regulator-min-microamp = <45000>;
@@ -99,24 +97,17 @@ LDO2 {
 					regulator-min-microvolt = <800000>;
 					regulator-max-microvolt = <3950000>;
 				};
-			};
-
-			charger {
-				compatible = "maxim,max77836-charger";
 
-				maxim,constant-uvolt = <4350000>;
-				maxim,fast-charge-uamp = <225000>;
-				maxim,eoc-uamp = <7500>;
-				maxim,ovp-uvolt = <6500000>;
+				safeout_reg: SAFEOUT {
+					regulator-name = "SAFEOUT";
+				};
 			};
 		};
 	};
 
-	haptics {
-		compatible = "regulator-haptic";
-		haptic-supply = <&motor_reg>;
-		min-microvolt = <1100000>;
-		max-microvolt = <2700000>;
+	memory@40000000 {
+		device_type = "memory";
+		reg = <0x40000000 0x1ff00000>;
 	};
 
 	thermal-zones {
@@ -136,6 +127,15 @@ map1 {
 			};
 		};
 	};
+
+	vemmc_reg: voltage-regulator-0 {
+		compatible = "regulator-fixed";
+		regulator-name = "V_EMMC_2.8V-fixed";
+		regulator-min-microvolt = <2800000>;
+		regulator-max-microvolt = <2800000>;
+		gpio = <&gpk0 2 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+	};
 };
 
 &adc {
@@ -219,6 +219,41 @@ s2mps14_osc: clocks {
 		};
 
 		regulators {
+			buck1_reg: BUCK1 {
+				regulator-name = "VAP_MIF_1.0V";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <900000>;
+				regulator-always-on;
+			};
+
+			buck2_reg: BUCK2 {
+				regulator-name = "VAP_ARM_1.0V";
+				regulator-min-microvolt = <850000>;
+				regulator-max-microvolt = <1150000>;
+				regulator-always-on;
+			};
+
+			buck3_reg: BUCK3 {
+				regulator-name = "VAP_INT3D_1.0V";
+				regulator-min-microvolt = <850000>;
+				regulator-max-microvolt = <1000000>;
+				regulator-always-on;
+			};
+
+			buck4_reg: BUCK4 {
+				regulator-name = "VCC_SUB_1.95V";
+				regulator-min-microvolt = <1950000>;
+				regulator-max-microvolt = <1950000>;
+				regulator-always-on;
+			};
+
+			buck5_reg: BUCK5 {
+				regulator-name = "VCC_SUB_1.35V";
+				regulator-min-microvolt = <1350000>;
+				regulator-max-microvolt = <1350000>;
+				regulator-always-on;
+			};
+
 			ldo1_reg: LDO1 {
 				regulator-name = "VAP_ALIVE_1.0V";
 				regulator-min-microvolt = <1000000>;
@@ -380,41 +415,6 @@ ldo25_reg: LDO25 {
 				regulator-min-microvolt = <1800000>;
 				regulator-max-microvolt = <1800000>;
 			};
-
-			buck1_reg: BUCK1 {
-				regulator-name = "VAP_MIF_1.0V";
-				regulator-min-microvolt = <800000>;
-				regulator-max-microvolt = <900000>;
-				regulator-always-on;
-			};
-
-			buck2_reg: BUCK2 {
-				regulator-name = "VAP_ARM_1.0V";
-				regulator-min-microvolt = <850000>;
-				regulator-max-microvolt = <1150000>;
-				regulator-always-on;
-			};
-
-			buck3_reg: BUCK3 {
-				regulator-name = "VAP_INT3D_1.0V";
-				regulator-min-microvolt = <850000>;
-				regulator-max-microvolt = <1000000>;
-				regulator-always-on;
-			};
-
-			buck4_reg: BUCK4 {
-				regulator-name = "VCC_SUB_1.95V";
-				regulator-min-microvolt = <1950000>;
-				regulator-max-microvolt = <1950000>;
-				regulator-always-on;
-			};
-
-			buck5_reg: BUCK5 {
-				regulator-name = "VCC_SUB_1.35V";
-				regulator-min-microvolt = <1350000>;
-				regulator-max-microvolt = <1350000>;
-				regulator-always-on;
-			};
 		};
 	};
 };

-- 
2.43.0

