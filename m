Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632708;
	b=ktmq/O5JkBuyqK8GFIi5fLkGXrgfWs7eCTiiiDRfKSwL2vTJwIpa7ITFs1fytjrnCmsk
	 FMHRJYPWsqAODRcwU4jhCoCmxW22SK7ATcw6/2qQBXE+ESqNP4V4a/Lb8RVeQCw9yHemQ
	 cncuRJ2c2RkJiA31lsM/97VSyW+lHe6GXscLazY40YVghbnGyXdFoRdNw9iftrTFXZE7A
	 3Heq3v5tQsbiIEX86yJOEI2bgYBwg5WR4r/4qAZNgT+snwS6rbHSvrIe1YLpDBK5lxjWL
	 IJuyzBlUihRv+XMKC5fQYLclTOrbMgJBZhPb/LS0U9bGpDwWeJCuKLFHj33JCXczzSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632708;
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
	bh=JHdocXrSzwdPZRiwGNkVKGo+BsSg3n5Sd3bnJ76Q5fs=;
	b=w1TALzBHcl+6Hvrx0DR4Bij4qpb4holOhu3eW8t5teLnzPZQJ9WjS1SGOx8F+Q6I6zHQ
	 70Vxqk0/Nr6mMyxyVp/WpnDZKL5T4waARYDwYtS81TC5TYoOlIw1K6kntz6JHMNmLuq+t
	 JOP7Z5c5SugR4gh8EKUXhugzt21iyeNsTtqfVcyDOmyF+JtuI9+ake2Uzoi1XBqpkTUtw
	 dCIGqxqEV6N3ddTO5ytbk4AsQr8B2aBsIgKKvONsoLF/7EGXvLxWGHq3TncS6QFDC279I
	 GDGGsnZ501NrUq6NARAGFeTh18CqTZHxCCMvZQclc8qfCcgAN0mROCTOfnNmphTocwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=fHOQcJNc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.36
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011036.outbound.protection.outlook.com [52.101.65.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF1A606A31D;
	Mon,  7 Dec 2026 08:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=fHOQcJNc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ARX6DzoCNEt47pSc8iCtQ/ehMnVDnpVxvFnLtpGyVADqSYuSTnUCivcNomvUGjbnjDApBHu5EfimYBPZLOf9Yq0xF79ZLAB5ymx2y9xKQGq3bokTWSJJp8QqBQWhdOvRwVH1g6AQu3ikNsxqgCCuGXPMI318i/LAkx68U6hmW5kxxaCeYarfGOOP4s4NQVXgC8miTH7b55RJQa5JG3RKCEvJDsLCTlrJ2LrbXiQwXl7FPOaYEA/9RKqJGGvYTkjp/+L2vkqK8kKogBH6JScAHeBoAmNkHS4uaAh22wxA0iR4pTg6SIuXQjAAcTkxo5MmAvpw1I+C2Uu7RBTM5o1qiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JHdocXrSzwdPZRiwGNkVKGo+BsSg3n5Sd3bnJ76Q5fs=;
 b=ChVk8k6Tgn7mC/v/Oe9osss9lRGnSRB/5Z8GQyEdaBZwHzJsMf87UrL8q4kz2eScIcZW9j+cuxQ8y8UVDta4LDlm2KTIEM9ZxhQ+HjnWWWvA7wpZAyGRWw3a5CRVNisZ4no3aRodl6FKeI7cdA8wm8MJtuV3DpwueM/LGzSuGOCFaEgrevi5PlJ+zsL0FFDVCKuzLYV/hZJJCHhz4k6AHIdz5p1VlSZsf/BdYFffR4UQNIH84Yn8+7zKBpd3n+xLvlP0wcyIaRswgIJDVM2GvLousvyOZBSV3pmVQy3YAKsWhNLrv8m+G1M0nssAalC0apkQQAl7yg4gqWPaAS3U7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JHdocXrSzwdPZRiwGNkVKGo+BsSg3n5Sd3bnJ76Q5fs=;
 b=fHOQcJNcA13DH8kfg6a5Q/FKVZY6MXuDwQIfA7AWnGSHTbCnmSjp2egLoTXCiuSxD2aX/bYzKMbVuyrmUVQ2FNeiy+dukJu2G5d2uZ0Ql4Whya0k1pb+fh3h7r7E4IqsOKivN7oe8i/ylARAbdLyT4EwEA7PM64SdShwDopwqWM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by PA1PPF068AF84C7.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:38:18 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:18 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:26 +0100
Subject: [PATCH 13/22] ARM: dts: samsung: exynos3250-artik5: sort all
 properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-13-d703c6e16ec3@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2632; i=henrik@grimler.se;
 h=from:subject:message-id; bh=Eq/EDE0+TgeZ3ta8rZW0KJ/c8IMmTUTq134mkdvOpYo=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnA3rWJPxpXO4dzUxK9RwkgOpKhH3oYJfnsdg
 kvyE6UkRYeJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwNwAKCRCwB25JC3Fh
 a/eQB/sEoCQ1D0uSwx/5dsdt6HOYT6CiSXLvPrIvhDz1BCzM4ekJazusJtOxVMOxxUo+gc3S8+I
 HwcBrztmSrWyVjQLyBJTNysGo/ftHBvRm1bFRd8nZZAKNdKvypZmvDq9xCMU23+opYexrhfXTqE
 fTs/PnjgDh/9WIWajuWV+2t0r1zh59hvaW2iJQR50e3vah9Lw07wy0o9eZGVA92JnTZBlD4Oha3
 qza8NT7qikvBmSC4yd4bBE9Pq++wirsSw5YCcVHyFSkTEa/6FuS+EHr9Ar/lR85nDy/LGauEUVU
 JgXid2fk1/3V0ZpiguLNo7VGnzZDRtHMcWiSVAfb7KBvrfSV
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GVX0EPF0009E31C.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::4aa) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|PA1PPF068AF84C7:EE_
X-MS-PublicTrafficType: Email
client-request-id: f49b3af9-4342-4ccd-b8dc-dc23ab880897
request-id: f899ab84-3250-4d12-d7e6-08df543d712e
X-MS-Office365-Filtering-Correlation-Id: f899ab84-3250-4d12-d7e6-08df543d712e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|7416014|23010399003|10067099003|56012099006|261021135927099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	QktfpcabxFtNomUcju103hXAfD63Uoo3DDYgOZcobFZ8eppMspH0k/hfRl/zE7bfVdiPxuVQw5nSYBvDh0QaPIUWDKFF47U4OmL4+opovwXCm/IZTAJSocc/m1fpXbqy9mb7hYXMmt48qkJ2LG1FbJHG7I/X062KrL6osMliee7aAeFhFlW3Y4acEr3VXD9Ibi97a12Ki7HBZsO+fHHwVicGSzzpfIkJm244HOIk53eME/kfAVOzLvAR1yq+o1OEQWMBFMczLtl5I0VD69Do7ln5KeanDAv2+cQBYrBib2/hO3WErZkXZTIVJYylpoDiBYZ702AECYTyh07HxVmI6foRSQor6BwPMT6Zp93ARQfk/iSvn6Ulsra3rkbChh+8aRowxUICt5hGHh6U8+nkwFB+q2ApvAOBJyNgboNBSnW5FbS/Rt0Gkvx98Kia7a4T4myOcIL4WoniV7le/5w8QkK/lG1xdaTsH7AnVAHCmpPTVdxQL2H7Al0lll6aobp7G2QHkyyLB+/am7DHMaAumtC3Ic/E0YtJ9h6yhvkxpyXgkD5DjV4f0xWZuXiX4//jwQKK0JV3o7GlSdC5cSzFA0Pny/dDAqSPK3+T3x9CT1bu4IidE6wkKpgaddeKv3Cg5DTdj6LH2SJ/PNELO0aeLj6+MGSTFcUZ/kpgRU0R4Vs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(7416014)(23010399003)(10067099003)(56012099006)(261021135927099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OFpUaUFTMlJBM2s2ckpOTE9lbGNSQ3FUK2tWdkFmaVhBT3dLYWtOaXQrWld4?=
 =?utf-8?B?Nk1WQTVkOUFpVDEvbk42QmVFeFFSMzNhTEh6V1NBOHBFNjJ5Zyt0cllTUnJB?=
 =?utf-8?B?d1lKZlpwRkVnUjBHSXlud3BRbzlqaWh3aFBTYTlscjJGNnFSSS80Q2tRWlRU?=
 =?utf-8?B?SXhoNzlBYkFtRmZnOVJHdytCOWtzbURxK0dxbjkyS1NmUGFTTTF0TWpaT1Jo?=
 =?utf-8?B?WEN2OG5HVFJWY09qNy85VXhxNFBBUDBqQTRKTkR0MXN5Sm1CeFN3bFF2bm01?=
 =?utf-8?B?Z3lzUHUvVzJrYnAwcFBBNGlYVVN5SDJHNU9SQ3hxYmFUdUtYT0RNSTlRbS9t?=
 =?utf-8?B?cWpZcXFpb1ZVa2htSkdCbmplN0lZZDFqdXNIcHV1ZjFJOFdjazVLNUJ6eDFs?=
 =?utf-8?B?WG44dFE3L2M2S1BZdFppT0dTWnZpZkRSSUhJa1docHZhbXpURUZMQ0tSZHhy?=
 =?utf-8?B?bVZQLzRTTVh4K04wNlVEcEFRRk8yUTZRN3c3R3FyWkFNWHJjMkNxOUV0R2NN?=
 =?utf-8?B?Zm5tQUlVSjRuZG83ci9jTW9KRkJCVURKbzVFWitRV3MzSC9GVkdaYjhsazlW?=
 =?utf-8?B?YW5zQUJqaE56azJxeURtSURQSjNhdGtoUSs2ZTBTdlk0OUc3UGhiRXhJMUIz?=
 =?utf-8?B?TDlhV2haOTUya3luMEk1dVlTdTdnKyszNFlSMmgzemhUVG1yU3EvbSt4aklR?=
 =?utf-8?B?NTlEd1dwcFkwbXcreTZidDkwOW9XVWRGdzhZMGNMYkxJektvaDNub1JPdW1x?=
 =?utf-8?B?SDhENmJnSVN2a0s3YVB2Z1NCQTR4aXg0UTdIcWNabVEwSzloUzlkeFRhL05a?=
 =?utf-8?B?bFZnN0ttQWp5aS9DQlowenpXb1NTWkRMNVdNclNGZEs4ZXY4ajN3Tk5EYWVZ?=
 =?utf-8?B?dVIxRHJaYjQ0S2xVNzBGUEwxTnI3VGNxVTMxN2c2OGVERkVGZ3JIdEQyNW4y?=
 =?utf-8?B?bmZxbXpGQzhiME4rMXIwbG9kY1R4OTk0QnR1UzRldjVtSkZvVUZ2dWVwdmlO?=
 =?utf-8?B?NmtudlozZUxOZENIb1ZYK0M0a2dWdmI2SVR5S3psSFFWUEVFWmxweTZPaGda?=
 =?utf-8?B?VkEvc0g0NWZ2QXZtVUNqQWsrRGdQWi9YT2dram0rTmpaNnRGOGVxblVwU3Uw?=
 =?utf-8?B?SW9EOG1QM1RyRUcwTTlvaHk1cmFPZXFpS3ZoVjg0MTZNcmlIeWFFa0p2RGYr?=
 =?utf-8?B?cEVEekhyQy92RHJFbUZub2twV243VzlJaXU5QlNlUUZSRkdSWDhsWllyTjNJ?=
 =?utf-8?B?aHkydStnYnNwb1FadTJIT1ZoT1p4aGlEN0NDSDFUTUp1TVdIc3Y1NXh6Y0lS?=
 =?utf-8?B?ZDMzQnRNcnA0TFJ4elVrQm9YSHd0M2lldWIvUWpkcFpDSjVGenlrZk1FelQ2?=
 =?utf-8?B?bDJUS1Q3U2hsMnRhaldENkN1dUpjd0RNT2I4TS9JTXdWY1AxcnM1ZHB0QmJj?=
 =?utf-8?B?MVBhb21EQnFKSysrQUZlVEtnQlpNY2xURmp6UG92dnZCQ2VGWXVSd2NubWRD?=
 =?utf-8?B?M1lqZW8xZ24vajRjczJvS0hEUFBHblM2RnRBNmwrV1ZyQmxDSFpTMTcwT2Nl?=
 =?utf-8?B?T0lIblZGbzlqRjdHdHMydEtJRUlnNVVUWWRHWlZUUG9BZkFjVzBxV0VTaGVK?=
 =?utf-8?B?VWVoMUYxdTJIVUJtNEwzc3NlaldLMDZQRVJ1QmdZNUhlenVOVXgyY1RuVzh6?=
 =?utf-8?B?dWhrQnVsM25xcGJ4SU1nelR4UEdLUWJXYUdPS0ZZMFBJV0xHRnFnS3EzN0RX?=
 =?utf-8?B?Q0xXa1VsTFl6bTVEU3JlWElXUTFrbUZ1K0RuNUozK2FsZmNMOXZtYkxaV3dS?=
 =?utf-8?B?ellacDVqMG4yM1NWQnBIQUpPWDBzTmFoMEZzRDRoRElXcDZYdmh3bDBGWXQw?=
 =?utf-8?B?U2FkR3Uwd2FFMHlvcGtPcTkrbFV5ZVhkQ29nc3dPUUNJQ0FmMkMzSjNvWlpT?=
 =?utf-8?B?S3MxakNLcFcvZzNyWjFtSmp2SjcyMENKdE15RWc0Yit3bDIwenJEUzhIS01O?=
 =?utf-8?B?NkVQSVd3UmVaamQwTDFrZHpSS25wQ1o0bVMxL2xvdDJwWkVMaFVOVnVnS0dN?=
 =?utf-8?B?TEQ5RGVMT1RxU003dzc4UlpHS0NrOFBHdVhKK0JsMWhtZWJmSWdNVTRickpy?=
 =?utf-8?B?STZRU3hmQUJkQ2ZHU05YT2xZYlpRdldDQVhFb2IveHFYOXZyUjNLeXAxRzc4?=
 =?utf-8?B?UVZzb3lKWVlhRVNhMkpjRHZ3d1BaNUxQQ0oyOU15Sjdicm5sTWg4Y0tuUm02?=
 =?utf-8?B?QjhFY0dCK2pBK0UvdGhISTloZmZpR0tRUm5zYi8zM2l3UnUrdkdqRVRKREV3?=
 =?utf-8?B?a2g0SEtUR2UzY1EzZkRwZzIvVkRLRisxR1I2K0pFWmgxOE1LR0pZdz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f899ab84-3250-4d12-d7e6-08df543d712e
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:18.1589
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QAAewyGH9VDoolGg9X4z599tdJDsCaPXLgnEbAKl+9wjsGMUcK+6vYNHue7QJd43WnDbYH4CtVGYXN6I18uIyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PPF068AF84C7

compatible and reg should be places first, the vendor prefixed
properties be placed last before status, and the other properties be
sorted alphabetically. Fix it up, to make the nodes easier to follow,
and to fix warnings from dt-check-style in strict mode like:

  samsung/exynos3250-artik5.dtsi:89: [property-order] property 'pinctrl-names' must be placed after 'pinctrl-0'
  samsung/exynos3250-artik5.dtsi:91: [property-order] property 'reg' out of canonical order (should sort before 'pinctrl-0')

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
index dffa20ab8580..7b5939cc1d3f 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
@@ -84,11 +84,11 @@ &i2c_0 {
 
 	pmic@66 {
 		compatible = "samsung,s2mps14-pmic";
+		reg = <0x66>;
 		interrupt-parent = <&gpx3>;
 		interrupts = <5 IRQ_TYPE_LEVEL_LOW>;
-		pinctrl-names = "default";
 		pinctrl-0 = <&s2mps14_irq>;
-		reg = <0x66>;
+		pinctrl-names = "default";
 
 		s2mps14_osc: clocks {
 			compatible = "samsung,s2mps14-clk";
@@ -328,12 +328,12 @@ &mshc_0 {
 	clock-frequency = <100000000>;
 	max-frequency = <100000000>;
 	mmc-ddr-1_8v;
+	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
+	pinctrl-names = "default";
+	bus-width = <8>;
 	samsung,dw-mshc-ciu-div = <1>;
 	samsung,dw-mshc-sdr-timing = <0 1>;
 	samsung,dw-mshc-ddr-timing = <1 2>;
-	pinctrl-names = "default";
-	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
-	bus-width = <8>;
 
 	status = "okay";
 };
@@ -354,12 +354,12 @@ &mshc_1 {
 	card-detect-delay = <500>;
 	clock-frequency = <100000000>;
 	max-frequency = <100000000>;
+	pinctrl-0 = <&sd1_cmd &sd1_clk &sd1_bus1 &sd1_bus4 &wlanen>;
+	pinctrl-names = "default";
+	bus-width = <4>;
 	samsung,dw-mshc-ciu-div = <3>;
 	samsung,dw-mshc-sdr-timing = <0 1>;
 	samsung,dw-mshc-ddr-timing = <1 2>;
-	pinctrl-names = "default";
-	pinctrl-0 = <&sd1_cmd &sd1_clk &sd1_bus1 &sd1_bus4 &wlanen>;
-	bus-width = <4>;
 
 	status = "okay";
 };
@@ -418,8 +418,8 @@ &serial_0 {
 
 	bluetooth {
 		compatible = "brcm,bcm4330-bt";
-		pinctrl-names = "default";
 		pinctrl-0 = <&bten &btwake &bthostwake>;
+		pinctrl-names = "default";
 		max-speed = <3000000>;
 		shutdown-gpios = <&gpx1 7 GPIO_ACTIVE_HIGH>;
 		device-wakeup-gpios = <&gpx3 7 GPIO_ACTIVE_HIGH>;

-- 
2.43.0

