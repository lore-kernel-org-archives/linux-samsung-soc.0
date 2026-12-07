Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632674;
	b=mS1cw7K8z/sxzMYOLfVC4JYr1mIOx2wAmO5O9eY5czJH4G6r9X6hkDZ9WqQudA2x5ZXS
	 uHWkX11xCcj8yQi1YZc0sgtmxPkxqH0X+nfey9YlC7CXuUsNzAIN3guXhbPbMCmfIo1r/
	 slf6oGuWDlq7KNwIeyBE6Akuf/kbtb0ZizsR0Ezk/lZKMIBG1kzxSl+tf8argmPKauodE
	 R7y4r+QhDuE9v9SoCvfkbOgA1Evkp7ErAn2psuDf7Xz3Vu2vdnjWXE+a6AuNNSbL81t0u
	 7SlY/RxWJPEm1O2YRkPZTxAIk68EpLLTpc7ht8uVFnCN1D0Ce+zPPiesKK+isoG7nMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632674;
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
	bh=+SVRCCOLbhuH7ovL803YehQ/1NzVYLpLWHs5mjxWWa0=;
	b=HGgFqts8BTPzsRT7wACRktobM0KBsO8mfDxQocFoPry1DCQ2d5uFeykM5FsXmIOxBqQ4
	 eQ0eHUmLGqDK+5pUwhRNDVSNHhktwFffA3RhN/Vk8lcCsxW1knLnrYsBiO3zbEe3X4pNg
	 3i8v5Bb51Ress4U+pmn84aPMHEzjfJzHRfPJ0kdvDig6Blghp6vTi7jC0Ix0tZ8ptIeZ5
	 Y2SWyjNDQ0dcbSbIezmFEJcnuc/OeFkXK2KV1C6A4IRfo/m/c4Ixtqj1wWnqOgUQbCMAa
	 WFMFyt4FDgB5X71kf/5JnBgPjwDjVKM5fj7kNzsV34qu2Q+iu4gBXXwXLRAB5NiCg7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=b4TCrqkc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.36
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012036.outbound.protection.outlook.com [52.101.66.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A97606A321;
	Mon,  7 Dec 2026 08:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A97606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=b4TCrqkc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ue07cVlWlEIsa0ckAjbeGHsDlitt4n9vR43ysTL+l+T6cTJzP8ArTgmkmN7sRN+4M85JBAWAqN2NuKHe/h2l7RFgLEtvCx3ZOe/52Lj86jLXmGTzTR66p6u52EgNBlHnoUcZWhoKve3QoUJcL2n+qlKmdz+pGk7I6iMDY4Ias0W6MIQGoBLmI8VBGkuV5xY5B/q1LrcyMls/O31U+cIxxphNIxSXEN3u6GuocmaO4JsFCD+S6Z3DPFKP8+uVvTt+avxXv06XPx1TrXOks7mgZs1jJYU2w2AnMQknSnlv8nxNFalvGuU3HiHHpqHjQiRBcA/OQ+kK6JL+fGFb4S6scQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+SVRCCOLbhuH7ovL803YehQ/1NzVYLpLWHs5mjxWWa0=;
 b=Cv5iqpnccxlWWhmZVWJJUwtsCapwdRSyKeHTZAC0Q+zSFhU8u+E+tN5QYc83xWAn32jpnpvi5KhYLLmrW273/R+lRqxxKl4S1t1VQVQFKBZPw+mOpjc+E251jYJhKwpMhfYSgVLEtfKpqGWjMd+s3pX1JyjSHnCTF+lAjWaFRPhlm6qy9/3lc4H4jw4UfADAPP7Lp/7MgdUP5LqMCKElKjeQKllm6zZkHK6eNHXFEQBbHHpvKKO+WPzvf89iZHsKW046lkVYQKC+QAWykzXtp3BRb/0cmjbQCRg1BOwVdTNrm9VJ47iZYQDA/6mRUUGkAdWInFjb6A/6Q6KbAVgHvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+SVRCCOLbhuH7ovL803YehQ/1NzVYLpLWHs5mjxWWa0=;
 b=b4TCrqkcVOxs4m6D+SjzVOaNt2Rn2vqCmZ4ykwqKJmznzzzYVG78WNF+uD29ZlHO52gFCjDcU0ZtCWlPKvxflGWnF3z1bAQ5X9q5u9mWuOq+a4HSPo4T5TM0YYC2RQ96VxaXjOSjszQo5K8jn6jrq4TLn/OWTTiIdjnAx0stwsk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by GVXPR02MB11039.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:37:47 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:37:47 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:15 +0100
Subject: [PATCH 02/22] ARM: dts: samsung: exynos3250: fix alignment of
 multiline properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-2-d703c6e16ec3@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1006; i=henrik@grimler.se;
 h=from:subject:message-id; bh=eC3RxQg9v+Y5ga7aOCK8zPm5GFFesVD2Ltl4wZIBJR0=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnAWqsIGIUMyu0tDP6giAUBWmbLY2gRVE3onh
 1zkRGuML6+JATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwFgAKCRCwB25JC3Fh
 a3fKB/9SBY881F+3RV9uu9sm6kwQdZm/JFo8DdBSI/XpoqsCNg3abk5/JqkWTM1GRhJl1u2RlS6
 UXXxtZTAAGhIXVa1TPa3tfMR/HRj5yfhq6Q/p3bKR41IMC9uo/VrOJmaut1JlVfbYDpqBpDT9ao
 QnF/sH72tFI8C3yVhA7SHikMkZy+djQaDuBQneri4rnPlKsiIfEKOhSlOef8qVkMiVCoWF+gD5E
 LoEz1eq3wg8KUlF3hTg65rdLEWgaG/BXdvOYXWwXF/M/ZEHjpw3IcWBFrQL0VFqjieaAmUD976i
 qbYdb0/V8yZn6MwCExYtC75+YvYOQzdFx512C/aJ9zT3xybj
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GV2PEPF00048091.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::467) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|GVXPR02MB11039:EE_
X-MS-PublicTrafficType: Email
client-request-id: 96356370-d9db-4489-9a8d-d422ad1ae788
request-id: 85fff1a6-085f-4f37-ed6c-08df543d5ef1
X-MS-Office365-Filtering-Correlation-Id: 85fff1a6-085f-4f37-ed6c-08df543d5ef1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|7416014|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	dJJQW89tI/eQB2gas9gcbIR0z5swvvY5O3rTwwRpzg7VfsFmScU4V5WJdVjuZjN7a4JJ6uGxdBBjytziRcN+58YvVoybvdfrb5td9pYz9Gls3m6aHb+4sbw7eWPo5pwV+o6EiThUrA6hllHsFFcK5kXOx+iMRP5HIM6wFYXyXMJOEf9+emVEGsPAbO8r1WK9k31ZJESL1UFaOb3OJAvEKiwlCtDPyoOcPFbsMY5N579gllhMi4AN4qTjI9dncHJg6SYwMNVDkGOxWTsDXb+aGO0agcMTZKIoxYu//ZwYlmsWxy6zwydFpxo291iKoo2ow9Ixs5VDANNfmTj2KUebKKeLlKri7zwCfPrHH43HjuQ3uZiwQYirB0hOko6Ljft63Ju1ITd313u7RceO+1akdHtxkBiGW3o9KV841BKrih4S+6PSNgSxscbC6wMHv6qUCxdiscrX779szrOa+U9gUOpViZs1y0yuWnpsNUbz0aSm9VFR7Qv7oXEWOXwcOEbDMbLcHy/TWJohyLmj63upCw8qvOCl8RZakFn3W+Mgkj2qwlrQodMPWdJmRIzcYqCwX4rxlICciOSiZ9RwgmFFjIf87bzN6C6l8FZOX1s5PEVUq3OKeaBigqPGn8nNytAPT/e4FecJqJjnIXwRHVTf6n/SImDfd3icrP4J6R1O07o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WG9VV1o3WUhtQUNESzFDTFd1MnYxek9IRXRTbGlxaEp2OG9nSEZ5MzFCL1hk?=
 =?utf-8?B?elRhTm52cG55Yy9qeG9aRU1oTE5QdDNSTEtOb1g2YVIrZW9nbkpMM1l5dVpq?=
 =?utf-8?B?Q0Ezay9SeXBScnI3WTdwMEdSRmM5OTMzMTFNbEdGc01qY2RzMUs4dWpQd0NN?=
 =?utf-8?B?bHJVMm9MUzVZbFYraW9EQnJBaW5UcjRtNG9ORGF1RTkxV0ZFMytHdFRhQUJB?=
 =?utf-8?B?K3dUWGR5a21ZZFRmeEJKQUIzTTFpbVRFNGh5VmNGWG9oZEt2NnJqL2lhVHN0?=
 =?utf-8?B?UmdHQSthMjd4dGp5NlZxbGR3Z2x2Y204REZRWmFBT1JERjV2dU5OQjdtbVhB?=
 =?utf-8?B?YU90SGNYaFhCSkZ3dXJLQ3BUMVNhNkx5KysvSmJWcjVtZ252UEJ3Ykt2R2w1?=
 =?utf-8?B?OGhwa0xnc29CSncxRFI1dHRhRFFobmVoQzFSSUtVbWxRaDRrRHBrSjVkWVh5?=
 =?utf-8?B?bnhHTEJjTHpXaGpMY280M29mRy84ZTRES2k5VHk1QlFpTWNHRkJWN2Fjb2d6?=
 =?utf-8?B?QU1Zbk5QbkE0bHVITzdWbEh3TXd4L0k4QVVodWZHdFZOeGRJRFlrUld5bTVV?=
 =?utf-8?B?ZzkyMUxvVmtBVUJ3RUpCa2FpK2YwRVR3SmRoOGdlVzVITGY4ZGhobkJYV1lX?=
 =?utf-8?B?TUpaYkZWNW1EVCtlSmdWeWdjbjVjS0lpZlVvZE44dkdRTHVJRzRRREVEOGUy?=
 =?utf-8?B?TmJzSTVzRVZIenpiL3FaZUs2OW93NStORlM3SFVadFFLRVVzOU1RT0ZMTEUv?=
 =?utf-8?B?NHRoQUF0Ujk3UHpVZ3dSSklNRDdDb0l1MTJCUWFGRlBLR2FucW1wWExES2VO?=
 =?utf-8?B?em9HWmpjUDNCRXh3V1RheWVoeGdlWGpldHVtWG9lS3hpZ05nQkY4eFBmaCtM?=
 =?utf-8?B?UUxrWlJRNGpkUzViUUJ5RDRueDBkTGZWZHdmenRjM2NPMW5MQlFJWkxDaUpN?=
 =?utf-8?B?VURYWlpCb0szeS9jWkFseFFaZEJlVDZZczhPM0UzQ04xTGRUaTJoeWV1anpB?=
 =?utf-8?B?ektaQUVBaGl0dEN4a2lYVFRZQkNTMW1aL2hiMGpjZGxwZ0lja3R5YzBKTDdI?=
 =?utf-8?B?U3N3SEJ6clgxMUlFMVZXQThVRG5GK3ZxWENza0diMzNsZnBZalYxaG41dXlT?=
 =?utf-8?B?Y2cxa1VlR0dCd0xpS3ZCMlB1STFYWjJ3VTc0S1VzSDhrL1hYUWZ2Q0Y1aXQz?=
 =?utf-8?B?QnJzeWIxM3dsN1NWcGwwTk1yNW5SM0FYQ2tHRWlOcnRlYW44eFFvOW9DZ3VP?=
 =?utf-8?B?blVFUHQvYzFvYjFHK1VpZEtEL1FIRkdZM0p6THpwOW53RllLVGJ1WmVJdXFG?=
 =?utf-8?B?VUNadmthRnZVaEhYQVo1ZEI0MGNQYitpSm9jQWRFNmV3UkRGakVmd3pocHBU?=
 =?utf-8?B?TGVmc0FnbnJMMGNNQXVBbGdBQmtkSkJiT0dEZ2prOHFnQ1c0V1pOV2YyOWU5?=
 =?utf-8?B?Zk11bm9EY3dMcStuTXRNRW5FTHF6MnBLdFhPaDJLamV6ZGl3SitYUGtsZUtk?=
 =?utf-8?B?MGRyTzlFMnhWTXRuY3VTM2dCZWZJSzdhQ1huSFBCVXFNTzNOK3hORVBSTlpJ?=
 =?utf-8?B?UmpUaVIyUFVIU3JzRDZ4ejVGM1FxYlpGSFNYVC9iZXFRdWR2U2Ywb0dkWmk4?=
 =?utf-8?B?ZndQVEk1eEZLZXRLMVNBVFo3anBrUkg5VWFBTUxneGd6ZUVDYWY1Tks3Z3Z0?=
 =?utf-8?B?RHZuZE5yYkJLNmZLWUVrQlJtZjlFQzVRa09KR2EzaFN6ZnZHVmVrVUZWYUhz?=
 =?utf-8?B?VGM0c1FUcHB0RCtiMHhzYUs3VjhEVDV0RnlLTFY4TCtUQTM3eFF0cjFST2Q5?=
 =?utf-8?B?TThMZlV0WWk3VW9RR2swOXR1S09nTUZWaElPSWtZWE44R284SXYxK2tndHhk?=
 =?utf-8?B?VVoyQVVaYmpqYVMrbWdwSE4zM1BaMUdxaUFKTkNXckdOdlgvcldIQi91MmpD?=
 =?utf-8?B?bUhrWk16aXNIUFdIdEx0bDBMRDVTZU5pL2U2bUY4RXpjSVY3aThaK0hOaTRy?=
 =?utf-8?B?MFNQUFFQR2dHU0hZampLeHpIMklwb0k0MytHZnNSSDVwckhPMml4RU14a3FS?=
 =?utf-8?B?SFFCSjUyemJFSWx5VjVDSVhEM3NCaXhuREdpZGMxVUJsekp4a3ZxWnJsZ1dI?=
 =?utf-8?B?NytCYnNYUEw2bDhVMnFOQ2V1em9sMXRPRTJLZ083V0paY2JDWTRSajZLUmxm?=
 =?utf-8?B?UGw4SDJlQjErQ3BuMXRCY0F1amorOUp0VFZFeGhKQ3MrT2l1MTRYVC9za0Vy?=
 =?utf-8?B?c1gzclB1WUR1YWRpdUlld0JDdzU0eVJ5UW1TR2YxWEZVTkNiVDlQWStrL3Mr?=
 =?utf-8?B?OFZVZHZEY1dZZmxZV2orVi9OVWZCZW1KRDJ1YVg0M3NzdXpFTjM2UT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85fff1a6-085f-4f37-ed6c-08df543d5ef1
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:37:47.5027
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /aqwo9wnlPzFOYfxZqGCI/Ln8n/H2STBjx3ZBm+ySwTiLsrhlA1t9hAd57Op7hxG1Aj8F41dxOGc8BP8QKR3Eg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR02MB11039

Properties that span multiple lines should be aligned with " or
<. Update the nodes where applicable.

Fixes dt-check-style from continuation-lines warnings like:

  samsung/exynos3250.dtsi:472: [continuation-alignment] continuation should align to column 39 (to the value under <)

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250.dtsi b/arch/arm/boot/dts/samsung/exynos3250.dtsi
index cc7acb679736..43e2d179804f 100644
--- a/arch/arm/boot/dts/samsung/exynos3250.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250.dtsi
@@ -469,7 +469,7 @@ gic: interrupt-controller@10481000 {
 			      <0x10484000 0x2000>,
 			      <0x10486000 0x2000>;
 			interrupts = <GIC_PPI 9
-					(GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
+				      (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
 		};
 
 		timer@10050000 {

-- 
2.43.0

