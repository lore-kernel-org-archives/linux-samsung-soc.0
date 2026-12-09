Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801663;
	b=Y2daERxU1q6wj29f1wWDS/TggwqLLb6tWwErmuV5WH1jmCqdIIyds0dII243a4oVCV/N
	 14RYcBO9Ow+RgXnxcC49kWWWvplW9EEtA/xKImICJXQ8A9gdY1MqbnfFu4s5v41yikuCW
	 oSczrdyDJQ+6ZBR0xulKueX8QoK5nlXlzAXI0AK91EjdT0GLLXRaCo2c45S18AXY6Ye/4
	 mFWV5iy6TjjHxT4xdMAGloLSMVv4axO7vJFWilnjoabiyXs9v/WleLIePNZ3aznhlLMKx
	 pNLBRfXzzSHaZ6WzuGdncwWwtBv4+OEPYkmSBuscW/pQZkX7xbo2LHmP9V3zOeXEcGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801663;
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
	bh=39872trS8EtZBbA7eft8tfxEtb67HAJPs42uKL09uPM=;
	b=aEbaKD/pm4NfYXplMTCllhAMuzL36pr8MuQpIyAORn48y8BIAOL7RmAj0lLBHCpQziJ4
	 hVGqjG9z+kPOfghPeV5YkLWYLl6CxSkZHAPAxsX5Ll0gnwc8YIgpvflRYCOzmatQ0UEFJ
	 43EuRPyzezpvv4N5HdOUfZHnIIxMk+N6gVA+T1ZlqHQYOae5r2fCVKVzwDw/Tu+ohCw+I
	 U2ic7f2GrSliWpdqNEAy0em7oIsgfPJUP3IWN5rA4u/XeVtp4XZMOzIuXZjcBzhCra243
	 2XwxTcV0aI3c/ETs7YJ3r9+BFyhs5/zrC/vrNHpDbgfJLi60ZIvMqkqblYVyTfuOxuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=ewUuUx3k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.16
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012016.outbound.protection.outlook.com [52.101.66.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915E7606A32D;
	Wed,  9 Dec 2026 07:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 915E7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=ewUuUx3k
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FnrSU+EOcyUmVGdws/VsJ4WRR5U8XKX3VMM8L9jSwX7QCp8vBjFtdVNLbYR9Q2B6WyW0AO5Dt7M+/5iUfwaEH8g+uyYJ2ZR19j4T3SJjVV9lNO1ZbW8kCL6ulqtXdM7swjdaEXtXViXPZOW3xDHAp2/wIeAdclDo1vY9FAMg8TyBE3hVKCDemHigI81tzg4ymUr66PmGAvvXob1lqnglZC7R7o1Oe8fhBvC8K+tUgeHRs4QsI2Y7dNXLntEwF8gvVJg4gJK6P2XeQX9sxuqWA6ZYibGIe/OmUugnf8uKkjvyWwJMYJjQtRuk1bbXPR5t2UjSickVEuNQkIw5iGYLjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=39872trS8EtZBbA7eft8tfxEtb67HAJPs42uKL09uPM=;
 b=reRjUHj9OeN0Gxp5GBbMV4bRcaVeGcKGP22xNfetMU8lJ8U602aL45fUIOCjY4Fp7APozNCDrnQY2Yva3iIycZkaBP8a+twP+ku94jVA/k+aGUEsMzix+eljXIDiUrBnaz2xOugZBpUkPHcjRAsjHEXr+hIRO7gQItFSFLEhZUFtOda3UwmLwm/6NnzkqJytXWAuj1v3c6lF1Rur9mmFBAn08e2ZFemmY+Dj45SEyThcamVVpLvNtSDeU3HLUa/pjk3uEGCsdK79+F+ZKZCxJwj1EwlQ+2OTrmqpD3TOdc8gPA27ATEXklf/7FdpxEFjotty6jJ5lG7fzAxMZACFXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=39872trS8EtZBbA7eft8tfxEtb67HAJPs42uKL09uPM=;
 b=ewUuUx3koVtkvC138RrvssMlS1VUTNBaAWB/Wkcar6fEhzb145XZtszmgwuN9rEUmAebCtikWhVpz16jlwyrCc2d+6n6Mrw3ji7IOVwVXtCnnA/vvySmv3Rve7mm1KigCedC3JbQvGaABjBlEiJWGyIG9IFkr86JtB6v+UHnybg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DB9PR02MB6587.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:19 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:19 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:04 +0100
Subject: [PATCH v2 01/22] ARM: dts: samsung: exynos3250: use
 operating-points-v2
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-1-7c2183eddaed@grimler.se>
References: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
In-Reply-To: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2785; i=henrik@grimler.se;
 h=from:subject:message-id; bh=HSBXEwzwDCvnqKy5Hmm4rBqTzWXiKX1/uVe1FwWoGSw=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRPiu4r/818ieZPuWXvOuGeK92eVZ+ErXNAD
 qiT3MfOcFOJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkETwAKCRCwB25JC3Fh
 aymXB/sF2/BrANJDTmqHoNGXXjc6s9DaTXHRsB8FICABA/82oOSYfRFcurjEw5XUj8b39ayU3Vv
 z8kL+oXOyRntkPJXpv9UdjutvirQGfKVtrX9eYbgno3L6lVpiXQhZvqRUBv/gHWDmwOo//iG54A
 kT7J2GzdytkgKO40ze4QMg0tZyQTKPSax257EfK168/EmewrLkg4uaW9/9fFma4Zxaquf8xsza7
 uHspzeha8Sgw9IHcSRKWMJz4QG2oiz82AfCH4WfV1P+rKOeJutDz0pL4oa+4Hf4lj8m1vcsk1zU
 AmJQBwkL8C28H2LkNxRVjyA3pUldJxxkjXldWoDKkEV0c2fa
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0093.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:9::16) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DB9PR02MB6587:EE_
X-MS-PublicTrafficType: Email
client-request-id: 45dab995-405e-425d-a837-88646ec9fa1e
request-id: 0be4ba09-7f0a-4a48-b76c-08df55c6d5e9
X-MS-Office365-Filtering-Correlation-Id: 0be4ba09-7f0a-4a48-b76c-08df55c6d5e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|18002099003|22082099003|260925022911599003|260925021911599003|260925021311599003|56012099006|10067099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	0D3aFK0PcDs8EpjFXr/90xh+9FeJ3qixK0EJyhEHVLJxiB/sDLFfSkx5ZzkdZym3BLqJpW9PkfEPE0sk2re1uRfHAcVpw4tjfl0brrHRy2M3mmLKNPRfzb+00IDKrECvPloYPwioffRQKv7Hnk1qPOgHT2ct7GUmS/52uGjDH2KmW4sLZKIPLrGtXPt4XV9K5zH82vQ4PUFJdkf1E49SDZ4IX7zYzoe88d3Evvt7VrgtYO5g0vlAcLVzyPeyYB9OM6MaaPgVR8FUufsvPla2ejRcsARdD6YtSjGXfl60EB/ExrZ45/fIiEiH4+OAOCqC5AJJyLY2tnJ7midgiuRtVhzwVROdvI1ebDfA4ILDPE5aOAwOyBBtFioBCLeYsILpCpUuChXZf5G9k/UFkAkMOJNFeJLzQFVtjSvYtczIIc79GezWDi6BFT9VtUaFXVoxSpo3a1FwLu6UbMDyJ/TzJSQE8jcWge54AaM6OKiyTh3nC1v7ZeISxaZlIXuboQPnJ1OKdXY0OechTu+VwARPcaTnCyxsVDGAP8h7MW8ueNlSLn1KEY2HnYm6OFfza/QBk2o4lAX/DQR/q+GN61SMiouPzKMK/FLT7fjyPpvvdZAecwDpGpRC5OL0JvUzZzmCUtobZ+FiqYibfakzbGXq4xRssATOOEoyVTAGOIWxehA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:nb;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZitkeFZHeStDUXhuVzcxZk42RSttSGViY21pM2hIUXBiSVVNL2h1YWZURy9S?=
 =?utf-8?B?eGpSSGVWaTlLem94WlE0WWhOVkV4KzNWQjBOM0g3SGVJRmZxOElsalcwUDVG?=
 =?utf-8?B?aERPM3FxQzlsaFJhZ05DQzdYcUJtYWhFTkZiK0RPanFsNm9aUmtrZXdYYVdF?=
 =?utf-8?B?SDZzTzdQZHhsQVdORlh3b0sybDVqUUlCWmZEWFdjMm1oK3V0N1ZWZVgyN3M0?=
 =?utf-8?B?dmVmYTBvOVhDTm0wMW1IRVl1RVpDQ1F5MTlMNWZ4cVRuZnUzZVI2aVJXMWcz?=
 =?utf-8?B?b3R1Z01TcUFHb0hiRDJCbGVuS3R5VHNuVzQxdEU5VlE1NFp6Q1IrNzVscEI4?=
 =?utf-8?B?N3FpRTZqSk9NUng0NzRSYUQrMlQ5d3FnLysrY05HeTNBSE5XVFpvbm9xT2t3?=
 =?utf-8?B?RTRZMlBpTnlvVm5ITjJCeFdFQTd5OTg1VzRwdjlpcG1WVjB2bk9Xd3N5R2FR?=
 =?utf-8?B?eEZNcTlKZjZvS0JxZ1ExV0tEMW0xSHpWY0toVGx1ZE5YNlBXWXppa3dlbGVF?=
 =?utf-8?B?QjRJdUJwZC92OC9JYTdNMDJrRGFKMzI0c3lLMEh6TGRKOWl2NEx2aWZlS3V2?=
 =?utf-8?B?akZQd3N2d2hRZUs0dWwvN3FtdUhzWHF5cEFETC9DTVZZM3BqcGhiRVJXUlVF?=
 =?utf-8?B?MGY1SnMxM1hGYWQ0NTVJQnI3MHl5dDR1LzVtTTMvRUtMcGxEOVc0VUs4Tlhy?=
 =?utf-8?B?UDdOT0hKT2t4T2NnYyttU2gvUlFtb0l2a0NQRlYza09BZlVaN2lRd0lQVEdz?=
 =?utf-8?B?V1FMNzd1UTV4S2Qvb3lYbFA1V0s2cjBaNkZ4ZFkyeGRueS81VThLN2dIV1VD?=
 =?utf-8?B?KzAvVXAzcWJlQWIrWE1SK2hHN3k3QXBJazhkakh3QW5KMnJIZEFXMW1tN3dR?=
 =?utf-8?B?Sm5CaHFMNE1CaW9CZEYwQkJOYTAwem1VMVR4d0dvcm5uTU93WTVMb09qWGNq?=
 =?utf-8?B?QTU5eE84L2RWU25vdDQzR2hlcm9aYnY5Wnk0cXdLQ05TRkQyTjc4SmpwaFlp?=
 =?utf-8?B?cWFaRTI5TWFBelR6L1VHeitpa0tvTzdUOVRkSXZsVjhlMDJTakRmaHlwVVho?=
 =?utf-8?B?SE5yZXE0d3o3Tlk5UEtITEtWUDEvelZyM3hlVE9jb0hYUlFHV2k1Q0RYcDdO?=
 =?utf-8?B?K2RxSmdlVzlNT3o3ajkrbTFoa014dHNIb0EvVWVWUzFCbXA0YWpPREc0bkFJ?=
 =?utf-8?B?eXRVa285T1paSjFpRlU0K1Z1dVRDL0ZxNldndW1ES1RMamFJWVN6dWNkOHRl?=
 =?utf-8?B?VE9yRTdiL1JmWjA3NUFJT2JCVnllTTJTc1ZEK1czc21SM1Nmd2VRZ2VJZ2JR?=
 =?utf-8?B?LzRQbjJNcG1QUDl3TFVUNzllNmcybTIzTTdIb1VsOU9tM0xhRGpSUmZ1NTRM?=
 =?utf-8?B?dytiVFpPQTJUbnBqejhKZ3RUTTRrSW1kSmJ3ZHVWNklhR3FISDE3dXN5WDIw?=
 =?utf-8?B?QTBlclVpK3h3UzNDNGE4S0JBQ1FEeTdGOHBiaHZOUUtUVUc2VnZUYk9MT0hM?=
 =?utf-8?B?WWQ1SVJnTkV4N3VPY2FhS01qSkkya2JOclJrTzdoQktkQzZ6ejFUWGdMMkx3?=
 =?utf-8?B?Y1B5ejArR2pNS2VtaG91aUxFdXBwNnZQcXgycHZWbnFDODQwcWJneCtZRHNR?=
 =?utf-8?B?VWRuV3Z0NWhTbEk0Y005RStHQ2J4bllrZWxXRWs4Z3pYUmlGRVhyVldlak9j?=
 =?utf-8?B?VU9JWlZxVXRQd0NPMitVaGVhaWFqek04ZDQzK0NFZ0tBVW5hcUozQ0VEUDZ3?=
 =?utf-8?B?WmxYVVlLOThic0xaQ251V2x6aFUvRWowaGdSRzBTdVJxQjRjUXltb3NJK3Jo?=
 =?utf-8?B?Wlp4a24zWXRwWW9XeVpEU3AvMUd2UmVteGpuUkFhUmpkYmtySC9IZDR1R3Aw?=
 =?utf-8?B?TjFxaXp1Nit6OWU5T25UaE1RbWdtak94RkUyLzNvcFlSWjd3aVRWNDZoYnpp?=
 =?utf-8?B?M1dxL0s1ejN4YnpROHh4OWtsbW90ejAydG0wWXg2SVYraUdxY0pqcE51NmVj?=
 =?utf-8?B?OFk3OTZDNTlYRGtJREhNNlhHa1FaeUtkRUZaZWhYQlVUd1Vnb21ld3BQZVBC?=
 =?utf-8?B?Q2lpZFFOeTExTXV3NTZlbTk2QlhFUVk4eEsxL09xS0NGd2U1UEo2dlRLcHJy?=
 =?utf-8?B?RXg5Yy9RWWFjTVlHQ2Y3NytoSlZDS0c1MFVhNFpBaVZXcGVJRzVFcUhmWm1V?=
 =?utf-8?B?RS9WdTEyS24xankxWDl1aXg1QlhvZStQZC9nSHpURkxJeG9OTndPeHhqTU5n?=
 =?utf-8?B?T1hzUGppL0Z5ZWxubTJCSkNXV0laUk1vdTgwSjdHRWhjNnRQL09iek9GZWx3?=
 =?utf-8?B?QWZVWGR4TngyK1pkOXhRVFR5RlQvVDBhUmNOSCt1aFNvYTZsb2ZBQT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0be4ba09-7f0a-4a48-b76c-08df55c6d5e9
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:19.5127
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0xukNjq2COehHNdYO9VTResT8g/o3iMT8+nYx6wxFqhjT0qy9EATNp8VKUetcGVvevvd8H5/lGxjWbIRZh+OvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR02MB6587

operating-points (v1) is deprecated, switch to v2 instead. This fixes
continuation-lines warnings from dt-check-style at the same time,
i.e. warnings like:

  samsung/exynos3250.dtsi:222: [continuation-alignment] continuation should align to column 45 (to the value under <)

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250.dtsi | 81 ++++++++++++++++++++++---------
 1 file changed, 57 insertions(+), 24 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250.dtsi b/arch/arm/boot/dts/samsung/exynos3250.dtsi
index b6c3826a9424..93ed532133a8 100644
--- a/arch/arm/boot/dts/samsung/exynos3250.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250.dtsi
@@ -218,18 +218,7 @@ cpu0: cpu@0 {
 			clock-names = "cpu";
 			#cooling-cells = <2>;
 
-			operating-points = <
-				1000000 1150000
-				900000  1112500
-				800000  1075000
-				700000  1037500
-				600000  1000000
-				500000  962500
-				400000  925000
-				300000  887500
-				200000  850000
-				100000  850000
-			>;
+			operating-points-v2 = <&cpu_opp_table>;
 		};
 
 		cpu1: cpu@1 {
@@ -241,18 +230,7 @@ cpu1: cpu@1 {
 			clock-names = "cpu";
 			#cooling-cells = <2>;
 
-			operating-points = <
-				1000000 1150000
-				900000  1112500
-				800000  1075000
-				700000  1037500
-				600000  1000000
-				500000  962500
-				400000  925000
-				300000  887500
-				200000  850000
-				100000  850000
-			>;
+			operating-points-v2 = <&cpu_opp_table>;
 		};
 	};
 
@@ -302,6 +280,61 @@ opp-200000000 {
 		};
 	};
 
+	cpu_opp_table: opp-table-1 {
+		compatible = "operating-points-v2";
+		opp-shared;
+
+		opp-100000000 {
+			opp-hz = /bits/ 64 <100000000>;
+			opp-microvolt = <850000>;
+		};
+
+		opp-200000000 {
+			opp-hz = /bits/ 64 <200000000>;
+			opp-microvolt = <850000>;
+		};
+
+		opp-300000000 {
+			opp-hz = /bits/ 64 <300000000>;
+			opp-microvolt = <887500>;
+		};
+
+		opp-400000000 {
+			opp-hz = /bits/ 64 <400000000>;
+			opp-microvolt = <925000>;
+		};
+
+		opp-500000000 {
+			opp-hz = /bits/ 64 <500000000>;
+			opp-microvolt = <962500>;
+		};
+
+		opp-600000000 {
+			opp-hz = /bits/ 64 <600000000>;
+			opp-microvolt = <1000000>;
+		};
+
+		opp-700000000 {
+			opp-hz = /bits/ 64 <700000000>;
+			opp-microvolt = <1037500>;
+		};
+
+		opp-800000000 {
+			opp-hz = /bits/ 64 <800000000>;
+			opp-microvolt = <1075000>;
+		};
+
+		opp-900000000 {
+			opp-hz = /bits/ 64 <900000000>;
+			opp-microvolt = <1112500>;
+		};
+
+		opp-1000000000 {
+			opp-hz = /bits/ 64 <1000000000>;
+			opp-microvolt = <1150000>;
+		};
+	};
+
 	pmu {
 		compatible = "arm,cortex-a7-pmu";
 		interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>,

-- 
2.43.0

