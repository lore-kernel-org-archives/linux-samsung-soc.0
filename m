Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632710;
	b=RfAoFYxt4KC1RyxBpQsQJK9HwJVfGk4Yk81S+gkIV9js9F5kyqhlOKbfRVrIR78VSJ7I
	 91miJHMF4JllT9lYpjh047KGCrhM1GWqgPBQ8MkCmG/0wKPnuP/iu2RsgtFxo7fP5cwOH
	 rL6clWwYheZhDA37C8eiVkcCSVEivcXQ3GEcpoN0vHXZTZnv0Nr+qiYhIebH/ymd5zrTj
	 Gn+pBURoUsqNoLniEDfFt6FCbUgT7/3XIMJAIGka/bMUZoQf4+I3CKROIn4KKhu71N+kl
	 WAylbftdvFxKyWIg9Wp7oeocy/3O5dHwl9wvmMS+BEPdocsC5YZNh2nNK7yUFiIKe6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632710;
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
	bh=Zebg9kiVoNrhoj2C+ldQKI4VUCypfm/luqI2X54hb3s=;
	b=qQ8j2ARZgOAzAw4ZeIwR4NXgE5BPlHRwmIdCrA4Lf9nZiOVilvC5+xdZoWj3uqUNfvwh
	 91FzI1P4lxhMgzHRFeHuFyq4+m4dQTW5bHgGSqtybQI12Fdr9J8BTYZaHPywIdp4N6u/3
	 +8fFSybgOQOec40+EXueU0GsJqDjLYTOkVc2c3ElK3nV0ukaBRlwa/0/jmik6IWsP7CdT
	 fIm1wveNxr/dFXV4LNIWMZC2ZGBk2eqe3taQsCyoGIyx4rFhKDNtGgAX8VbRvt5ltDeG5
	 OScDnz2GNWOCs+Z8DeURafJS0mTY0IPJVvo+r11OyGJxxglqs3Ya3cOvDAnAGjy037A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=RTjZbVac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.19
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013019.outbound.protection.outlook.com [40.107.162.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B509606A334;
	Mon,  7 Dec 2026 08:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B509606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=RTjZbVac
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wu0yKeGvQsX02JonURVCkS/q7IY4e6/bS9osD/t1YD1sK17jY5Qart1EZcIwR61SQiu4qpri8U/RFslrd5rl705C53Gms+Rd6tG4zmu5zA65FVkjOIuYgs/DvJp4u89+id6IJ1QT8UZZe+xMal9la5gIK4LMbZODAYT7aYNbt38VfbRRqJD0bv+QyI8YFCDEyFVWkJ+ZzeRs/dZeDySwgVibGpTsvZvOP52g7p4jEe8ErbtNrWrrgQt0F4JXwOIONZ8LDgGcam41RBNQWZUiQ9idRi0dRGqxbRM4XHiVzeNWTSO1K1/sFe5TUhU2Oed3lDqeAD7qkdKfPwxZlTw+GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zebg9kiVoNrhoj2C+ldQKI4VUCypfm/luqI2X54hb3s=;
 b=VwQObXLDCjEvWx2PgvAt38gppfWrl/eHkaMOQMM1WmXmwyhIqf5KVGboNl7BrEiJH/yi7zmNpHR5TgI686VIBYQVhnQMKmJOdlwrTxjerfhxGda+nH0hOw2aZ8b3vSaoloRwEZAWgcVU01eWxxtX1onF6pPRMSrQ7nZHzAFoY9ht4DXkLbH6XQZEPbzR57aS5DQW7ZJiuvJv/Wo9nPfWvWam6cumQ8A4eZ/5R03qKbL088XqrznajampZUpxgvx9Ozc9Yr0iuh/9WVbz0n0xQ4bLtXjhVGglDxdVqYTtyFHu/MlYht3Zx2qtOoUZowU/bKU+sp6OCL6u4kOYDSpEgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zebg9kiVoNrhoj2C+ldQKI4VUCypfm/luqI2X54hb3s=;
 b=RTjZbVacTcIW+Y4q182kOlLhErMJBCHQeCofF0sO3eKlXd6KSnNoM65xzu1NAnMjHmNi3l2/YbkeyuBzkqHIbPRAVjrFii3XTy5XCTdX1LQiK4mH7WRPqTbD/2jYWoqxVY4pelyuS29NSMwMRkGR0PWRzdD+MWVGHN+PiLj6Q+k=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DB9PR02MB8817.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 08:38:26 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:26 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:30 +0100
Subject: [PATCH 17/22] ARM: dts: samsung: exynos3250-artik5-eval: add blank
 line before status
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-17-d703c6e16ec3@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1345; i=henrik@grimler.se;
 h=from:subject:message-id; bh=SF60d53jeI/NhctT8atnbYXE5iuYArD3aaogbl57uCs=;
 b=owGbwMvMwMW4gT3Pk7swMZvxtFoSQ7ZYgfORzXKJpXNmLD94ttN6vUyOZ2ao4gXJHqv4DzyzC
 lQ4ZqzpZDRmYWDkYpAVU2TRqddcN71TPkVy5aOzMINYmUCmMHBxCsBEiiay/xVsD+bc0ZrwdL7J
 kx7pufEft9u9++t19+F/51BzNuNb2036TeoPW7Kuls5XUflee/LD7IB7pg2N/50kwhsSfJxsTRm
 Fn/z9mvtWatftaSdO/0gPlJzVOK/+8cfmdTYnw95kKMgYbT/Bnxaasy5XsC2g74fJIye1kqbIk9
 ke88UOW+++VaJSrxMdf+BWS8PqtN9eiwtZNiqER/R8TQg88ffT16UsJS9mhnkyXv3be79jZv/LC
 2E7hY+HLHYxuxGcUdTl++uZ1COPr0vvJuaFXnY/+nFm9etT9598yK7K2F7QmnivWvWWcOmCGsu1
 Ih73zWOjgiLDqljcS//ZGK5Q55r1KnSuOnuMrP6LWy8rAQ==
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GV2PEPF00048164.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::496) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DB9PR02MB8817:EE_
X-MS-PublicTrafficType: Email
client-request-id: e084a426-0e08-4dbd-8339-36269ec27cad
request-id: 93bfd799-2cf8-489f-feec-08df543d75f1
X-MS-Office365-Filtering-Correlation-Id: 93bfd799-2cf8-489f-feec-08df543d75f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|376014|11063799006|18002099003|22082099003|10067099003|56012099006|261021121427099003|261021123027099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	0x4FwNUy7zjpJ2ovVeBE4/O0LdauMju5q3FGrC4PLiI7xKbIJjX20OF2129vjoIMixZ8N/DGHAgicN0jEMdL1jVfxeKnNKTfx/m4EKAf1implsqbycRFBDUVOLIdaPJ8JEYeh/ui91LZlPgMr4LdNvy5qx+E/SFdMuieMYENJTgl7dwh9FTj4PZRa8N0I3LcW4yaz3vsrVj9wD1zkg/l7A9wjPoEJWoM+OCoNZSYLT20YFg1JcR9SlIQxnv7LrUamqkTLVJD7Yq+L/5XkuE4SJCDb87hvCv0ctAHDKGhzPEYF+MEry1BnDQeLSykH6D7vzFzvCnoDyoaP9TJpi0klTFHbg9rKijiSf58ciUEe5yVvnsko8cH2VasaZw/ZM+KUSgoB857PaW5lliIj7UtCedvepewGt3sGd4Mvc/0wTc8+Iav6lqjbezNs42OcVcQDkbm0P/zeOcu3CMcmVsEwoklJS6HpkqUC6p9rZm7nlf7ls3a2ZCo61/cHx5ehdNoZaB6TNt6EVGZvKVv8Hw1ivR4znMC0kDR2TV6xVDEfm66pbT2NifOLC5JF+nsJznrVl4c3XJXJuG2cOKnh1NMkIIki7iXs38gu4f1M+srDOGYBpKeJsutxImhn54eQ5zSKmokG1GzUtP0+t/ZOPzQbB8YbTY30vJ58GVkxmEFFA0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RXFOWDhqYStuTVFuMFRoSjBhdUhnVmxLcEFWcVZMM1VQeDZUSXAxajZ6MHlk?=
 =?utf-8?B?aVp0Z1NDcG15NGVlaktTa3lHTm1tVk1LR0VIMlYyLzh5OVpJT0ZJNVBsQktt?=
 =?utf-8?B?UEFKU2tJU3MyRXVOWEZ4L3ZOc2s3dkRFSk1GU1M2UXYxaktRV1FuVWNNME5O?=
 =?utf-8?B?Zmdja1dpdnlTeXZMN1E4SGw5SzFZcFI2OXVxb3Q3VXBVV05ZaWc3eGp1ZjY1?=
 =?utf-8?B?ZHJTYy9VWFBMdU1KUS84Kyt3QU4rRS9QNnRnak40TW8xUTRBdERvQy9JanRT?=
 =?utf-8?B?amw1dEpKN0dGTHh2MnQvMlJxUUpQTXZjVkdlZVdJRUU1TVNoaFlBdElEdlV5?=
 =?utf-8?B?L0Y4dE5HclViZ05lTkZhdlk0WHNOYi9BUHlOWVlsVEFsaFBvb1pRT1hheEVW?=
 =?utf-8?B?S0tKb3JXTGhiRWs2ZUpoM0MydHhTMHhUemxueG5yeDRMRVZRd1Mva2FJTHhU?=
 =?utf-8?B?TU5CRitUaWVORTBoQW5RMUlZVERjSWc4eUdtS0NySytWS0VpZ05jSXJLTFNZ?=
 =?utf-8?B?NmVtSmJlbXVaUkhWTmlFUUQ3VHlmSmdWb0hTcUtGT2V1QU1hRVdMdys0bjdP?=
 =?utf-8?B?WEIrZTJsa2grb25NKzY1NUZSNHRDblFWVW9zQVR6cVowN3V5MWtGdjFpQzZ2?=
 =?utf-8?B?SEh6VlR1STB1eUdVNGNzVXJVclBTWE5RNHZJZFpBODNMY2RlNVYwdkw0SEl1?=
 =?utf-8?B?MG9USzdnaXBSYWFqY0E0dGt2VzI0N3VFb1lqVllZeWw5K3VZa3FMSkVSZVdC?=
 =?utf-8?B?N3pWMm9hRXhuNldCYk1rK2RkOTZuVTBHbzMxMk9VN0VuQkpRR01TalQ1aCtY?=
 =?utf-8?B?dyt4ZWgyVlo0WGFUbmkrcWFTR3J6R05VZ1FhQmNmelE0clFrY1pMM01GYWpy?=
 =?utf-8?B?ZnR3M0ptdWJSbDNPSVUrUXFrMEdWMStkNXoreEJKdHVzWm85U201TlhGWHlv?=
 =?utf-8?B?eW0rTTF3dVpiKzBmODlEUllnbEN3KzNYWUJrMDZ2R1ZLaDJBTFZyZEhEczFC?=
 =?utf-8?B?aTFCTHRKanRQQ1BTcnVpRmZXVVNMaFdhckQzUCtxcFdMQ2tqSW9KYldaQmtU?=
 =?utf-8?B?bDVmZjNISHdKK1E2YTVKbmszT0h5MFlHQUJOWXZKR21ETExWNlJuNzBQNUo5?=
 =?utf-8?B?UmdJWVFrSFg2QTNXWm90c3ZyemlGbTErQXBLQ1pNa2t1OFBBdG11NURmc3JK?=
 =?utf-8?B?di9YVCtORWRTdGM3ZjFxOWpFb2ppWEppdXZnSG83L0YwMzNpdEI4WmFKR2do?=
 =?utf-8?B?TUVyMHVtc1MyK09iTFJncmpQcVQrRXlBS3BXN3N4NE5RbktWSmQxK3hycTIv?=
 =?utf-8?B?R1VqdmkrWTlxcDJHRU1LWG5SQlN0VzdDZlQ0U25hTDMvZWg4bHhhTXZzaENq?=
 =?utf-8?B?Y0kvZXVOK3RhOUg5Mm15NGVXMndZYW42aVdvWDFPa3VseGNwQys2Zzg2WjhX?=
 =?utf-8?B?R3FnV05ZTWJqbzR4U0s0VHJoejBCV2FsNWdoQzd3clJDOWx1QWNGWkdOVmhY?=
 =?utf-8?B?V1lWTXZFVWlOWkxaTE5DbWQ0THdrMnVJd3Z3NEVENmVzc2diTlJYWWdRYkpt?=
 =?utf-8?B?bzhpL29nSEdBSmpqWHowT0tGMEgxQWNYRC9Hc0NidlVLVmVnVHFoUnkyL1BG?=
 =?utf-8?B?dWNwcHlYSmxPa1dxSlJ2TVN3dnU1MHZqRmxRQzdyU1kwWFdhSmJQSHR6SnJD?=
 =?utf-8?B?QXVVZlBZUW1uaENhcFRkZzBndXJCajZ0empKU0UyUlpJcVQ5aHBpNS9jZWQ0?=
 =?utf-8?B?NXlGamhVUCswK3hjYjhhdnFTamdYakVTRmhWZTJqNUo4a1lDeEhocU5EQXp1?=
 =?utf-8?B?OTJLWEpGN2x5czZ0aHllem10ODVISVZBOHhZTmFKQnY4QmlFVmQ3VTVvM3Vz?=
 =?utf-8?B?YUIxSDd1SjZZSWl4ZUd4eEtlMXdMZXowN0ZUUVJqRTZVaTVLVlg4TWxsTEVj?=
 =?utf-8?B?VkRtVFhFWjNDbW8zWksvSzZBKzA5SVBHTWZpM3hNMnc5TEMwRU1KSVhVdTlk?=
 =?utf-8?B?U1daWElGVitBNEJpandGUkZmUUZ6UFVZNVhrRFNRcGF1M05tbWJsc3h5RGhv?=
 =?utf-8?B?S3JjWm04QVNkQ2JKWTZRcmJtdDJrVThFM2sxUGdEaW9GRkRRdldqS1FBOENh?=
 =?utf-8?B?WWFxQjlQMlNRWTFHTjVXdWlCR3prY2UwZURZeU1YWjlPUEpta3Q5djJtZU96?=
 =?utf-8?B?S1Vlajd5WFdWR0IxSldOb3g2R29ZdHN6cXBtNklzK2I2NTBhZHRYTnlhVmVi?=
 =?utf-8?B?YlRYdmxqS0hHVFArOUQvcGtLRzNVODdrTlRmcUZFYmpLZDZnNmVCZE9YTnQ4?=
 =?utf-8?B?MzB5SEhmcXFDc2ZpV211WnVIWEQwY2xBZXk5Y29ENDZFbU1iaXljQT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93bfd799-2cf8-489f-feec-08df543d75f1
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:26.1082
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lsW4DpCXAaWfh1D2cODcSQeQu1LiAhJposTKzjDxF9LcSigPE5YUP8WMA0nwFkda8q/wFM8xzKcpJmuo+KqSbA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR02MB8817

The status property should be last and follow an empty line. Move and
and blank lines where applicable, to fix warnings from dt-check-style
in strict mode like:

  samsung/exynos3250-artik5-eval.dts:38: [required-blank-lines] "status" must be preceded by a blank line

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
index 38a3ffd3d78a..76b9f50ca4cd 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
@@ -35,6 +35,7 @@ &mshc_2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sd2_cmd &sd2_clk &sd2_cd &sd2_bus1 &sd2_bus4>;
 	bus-width = <4>;
+
 	status = "okay";
 };
 
@@ -43,7 +44,6 @@ &serial_2 {
 };
 
 &spi_0 {
-	status = "okay";
 	cs-gpios = <&gpx3 4 GPIO_ACTIVE_LOW>, <0>;
 
 	assigned-clocks = <&cmu CLK_MOUT_SPI0>, <&cmu CLK_DIV_SPI0>,
@@ -53,6 +53,8 @@ &spi_0 {
 				 <&cmu CLK_DIV_SPI0>,     /* for: CLK_DIV_SPI0_PRE */
 				 <&cmu CLK_DIV_SPI0_PRE>; /* for: CLK_SCLK_SPI0 */
 
+	status = "okay";
+
 	ethernet@0 {
 		compatible = "asix,ax88796c";
 		reg = <0x0>;

-- 
2.43.0

