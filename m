Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801664;
	b=erzSHK0j9AVaqYfLuO/RsoVj/7864chR07bF0rz3ARQbknHO546jPxG/uzClv09da39R
	 BhWkh4FDz4oThb53imjXe7YC2ZyuW/SCFmo+qRmcsOYtMYinFvjKOUjdoUenFLDvYv8YT
	 zMeKdFQEbofdF+QufIBFjg4FllHXDmHe0ruTurlKSSpgZeCNX48XTfyg32vC7cq8/5iQV
	 c21r6BRnFZdVdBUy6SxwSjtx+N7JRGgrWa41+uaoV3iTHdJM9eJxLEDPnxdZM+KPYQpZs
	 mr4ipJ7v3esPViNBNnDe5GrATExH12Wrcub0m/EQxVULxFHwOJi5EvfJKLfUjjFtc7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801664;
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
	bh=jt4/6/K8iKbjs6r3Sbo1vZP/vsBL/mZB6iwwo7j1HYs=;
	b=09BKrrQgeKBimcAo5HxR5DV4HRSXIfLKC/AgleGlnnZF02lvV6p9ri9FCXPRWifJJ1Ix
	 qjUXGtDLHU/uOElLWRfm4spk8zROdjJ+M5bpR3XYt3LNQ4xhXbaCytmdG9X+2I7R1t5xe
	 ZvPK0PHOoGNYM0tzCsy5Al0ilskUke6+lTMP/kXDjaviV61io3UXMI7awQK56995Hqyuk
	 28rBStS6DAGSBaH3dvLPMCO9zGWaVe15EQHHPbLN+JX18fxVINztUx7WCqSLwVidD8Gko
	 T3laUwhcqzEsqYlq5rGFHnn0np0F6OfbzVJAFknhCX3uEfHn6uEmkrFQusN6+lpPgZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=jsdxuXnU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.65
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010065.outbound.protection.outlook.com [52.101.84.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7F8606A68B;
	Wed,  9 Dec 2026 07:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA7F8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=jsdxuXnU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C2BItD4d4SY15feh9CfYKYF/V0uaWwVtYkwyqkJb5leSGX0cOcinzonCFMbW4o2X3W/4ar1ka8I8JiikzamoXHwPHMxr4LCOszNWjFcKnV7+4pLq6MPTcRZLHTGoxB3/dKzTJO4WoSpI/2uYYB++RJmGTdgg2F3tf7nVKLTpB4wfFUCppA77eJmS32N+iJV+HgkHvz2RhJvJkI/zxH6SzfnZ4mMjrkDPtwYPZ2C4n55jHE9tpMd8hFjMxiWAZRRVory7H+RNZxPItRFxEsIxLodt9qL+rrE54F9RVjmICEzcdyQCTGP0Wdu/8TVShw8CfK4iVN13dMuiXnMbWiYlUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jt4/6/K8iKbjs6r3Sbo1vZP/vsBL/mZB6iwwo7j1HYs=;
 b=e15gngcaVdI132XaLxoRJ+tXgtHu4oGp0JpeooHIIi5u/GpQCdia+GuhETwF4uDWNikDk47L+hUwNGQR3Ax5CD7UnF4kKNq8CPP4joPATFgM63hfaeJJkWaaSH0/e5dYhTEWzimkGyv4LDHdwny2Rge+fvW+zS5OF5ua3uIl2QGAXuBuEDx3kopSmc27/wTkGr8efTM370CU7e6KDYG5OP6p1XDpkpdP1OhPTQFx3HsdA4CRKl2y4JhsqvKOypJviUWTO8aMHRPs237GWkZ0/9/eeqcY0BLumrUJeK4JxWg+eO4rU9oISQMgsThM9H6cVdSnpsjgHnA7VSmIBRJfGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jt4/6/K8iKbjs6r3Sbo1vZP/vsBL/mZB6iwwo7j1HYs=;
 b=jsdxuXnUY8J8WaDkgl/abPuVuBiz1RjUXRwsL/uhMwpBV5coFH+Z96zY/YdXI8fl5xWz4teG8RriaEOKZixkhYmDXXtcmfHWU8grzc/yyACF1ZcB7mMmqknmA9WEhquaW/6ykgxIlXwQN2PtBlE9oCvFyhc1ihnWO6RtwkxPXko=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DB9PR02MB6844.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:21 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:20 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:05 +0100
Subject: [PATCH v2 02/22] ARM: dts: samsung: exynos3250: fix alignment of
 multiline properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-2-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1006; i=henrik@grimler.se;
 h=from:subject:message-id; bh=xzZm/Y1wAqeJhT+RyP4Ra+e543QrU6arsPGI7AaJxoU=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRRdqV47tlYx1LgF4vadye0EM3np+DB7Vipw
 QcxwJVOl0GJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEUQAKCRCwB25JC3Fh
 a/m7B/9g12MnNaazRjaIjZbMN7LW3jVuXAhm9Vl9sRnAZY0DDpWSoLc336owVpdouSkjCCkTvDk
 gkUxEA8ZUL+vy1fReuPBLwmVv4+iQ/o6ww1mMVmm/b3tEdREqYVGaKinqlq2wSDMWHZ1J0C0BDK
 cRbQ2+13FEO16rjADm55M6V3tNJNSs1FA8MI8+ZJGfOGxUG76GWeH0XUEtFNKRTJceMsletQqi8
 3UkcFLc+uzysUJZryI5ZB6hjhcH9AzQVpbKOHhIoXU4kKpKzvpXlakC046INaLoOxZrl+pAeO39
 ltUZKUO0s19t29sS6tZuxVLzF8bIepDeQLdWyozaYmyB4hqq
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0053.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:b::32) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DB9PR02MB6844:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9b3fa5d1-e934-4a35-b874-db11d6c07400
request-id: 082f073b-ad99-4363-ea2b-08df55c6d6ca
X-MS-Office365-Filtering-Correlation-Id: 082f073b-ad99-4363-ea2b-08df55c6d6ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|10067099003|261102123227099003|56012099006|261021123027099003|261021121427099003|261009223027099003|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	CXfUB6/NJipUDoqiuT1tNVAmr7jDuSAQF2ibT5FmP1IdBviGUhp933OTrBA0o7Z5t0iqW3DBiWoovebijwk7gEhNmv/eo9cbf2HoapClne36R7INffcyQLQoA6nSpLlEN5p7lTItKgCdYAvC5l9WiyAEb3wyBsdqGUEsJoxeIcgaeTOeZI8GfSD67AWJjhAX+r0g/gs8gNLkgok2Cgl5p4P1HXxavFpt6wSwV2LaSXmPjOf2tnXp4nKW+UDWjjE5+Jg629sn4Qo1Yul9gkZkH8+Pb8yXk8pHjGtkB6zuKfQfjzgAgyJeQ6lXOSEENy4ybQM5lQi2gNkzo6ZSz2E7z7MvFwq++LCnVekuJ1yNfP1l21Zp1+o2iNQmPSrKeCsTTU3fAVxQF4YyWDfpfDZP/GCQbeCTb310B5IVqGx+ynA9j9vSmQBFOo7fE01b0ujF074vmynPKhydlW9psc64+LM3lYhMNbomfjIZf3QdHRoavyFU6mZ6SHxX8en/OJUWWZ0prHwqHNVozN+gIj7+7s8BygHJA+84JLN/ML+/V7YDmhvj0dhkmBlyrBAGR36xUzxv8Ts4PsLPWMDl6yjzcEpnhItjkXVwnTrVRP1OV6dtMcU89y9Q5uWgO0YOd7UrcukwR7Kl7UVAa1B5nHFQyEt8gZfZLGGXOFxFa2GSVJ8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bSt2eHpEYU1BMzNSRUpOaFNEbmd2b3I3Mk5GdE8wUHcwcGhiMGtRbnFTN0Vx?=
 =?utf-8?B?UWUzcTRBb2pSUWVubkhFSllpbTNTWWN0YTNDYkhZRzAxWHRWOTRLOGo4SUpT?=
 =?utf-8?B?ODhtNTNlTXpnOVExSXlsZWRkMHRKR3gva2h6MDVvR1NJS1hLWFV2MGpLWTZo?=
 =?utf-8?B?TldtVDJLMjYzQ2JqOXd1ZU1IdUdUb1BnZEljMmY2a0lCVk5RT21WeVgvellD?=
 =?utf-8?B?RzRSUDVyb2loam5lSlVjSUE4TkpkVVZrQ0EvUDZhUk9CTVpzU3pYMXEvVDdL?=
 =?utf-8?B?WW1qb3RobURKK0hVdUE4UXpPbzNUc1lKeGhRY3k1RnpueUFmU2RoeWRzOW5L?=
 =?utf-8?B?U0VFb292ZTMwblFjWFExbjljT2VOdzF2M1ArRVVBVW1MUmhiWnVXUG1LY2tD?=
 =?utf-8?B?MVA5Qk5mR3piQmVQYXdxd1IyZllMYmpaSTR0eEpEa0twWkJ3Y3VaY3JZVkVk?=
 =?utf-8?B?Mk9qTFVYMEprbllsdkJaaWhkOEFNaTR2TnZJUTZHTGRjTHU0L2J6ckIxdlZy?=
 =?utf-8?B?TXcydTF3TjA5bHRRVVVkZWlmVlM4SWdDUytheHRpWXNKTTN2M04yQnVmV1F6?=
 =?utf-8?B?MDdjK2xXMWh0b1h1L0dYRzgwNWVNRGgxYitDR3hwQTJPRmh3YnB5eXhFbDdW?=
 =?utf-8?B?MGR5RE15RG5mL2JBT1FwcSt6VWNuU2NuTXhyMzhJMysrOVJOaGdDOElmRVNE?=
 =?utf-8?B?VVBPQVFJa1NXTlJITVY2bXc2c3U4L2NjcFFQN256VGVYUmpJRHJ4L0oxM0ps?=
 =?utf-8?B?d2JSaVVUTTlMRVo5L3JIMVRzYlRLK2N0dzcvU25lRkxPVTBUekFHLzJXMjBW?=
 =?utf-8?B?M1dQVWJOVVMrM091Tm56TWN1RVlDR0pYcWkveGNwNUhoeGtlNW5zK05rZ1VP?=
 =?utf-8?B?bFJQeFRuZXJlN1BEWHgwL2Q3Y0t1N2paLzAzdGZkRjF3MlcrL3p1VnFDK21J?=
 =?utf-8?B?bEZtTkV2RXkxUE16M2tidTgyZzNmQW1DUDJXeTRxckxxYlpFQW5QbVZlaUpX?=
 =?utf-8?B?N0grWGNLSGJDb21saTBNZERXYjlLalRHVm82WkswU1dyYmExaWZCT0dLK0Yz?=
 =?utf-8?B?eWd4N3MxRURTN0pVZ2xLeGRLWE1INmh6NXhhS2pTeVI3QlN6UFg1Y0VBemVY?=
 =?utf-8?B?cnZxbEZuZXNvZmplVFAzbHZRWUsxWVRBL2dYaURGZGQvWjBQR3NyVHlwbmJ2?=
 =?utf-8?B?MjFUZngyZGYvbDgxeHh3QWh0aXFzcUd3aEN5ZGtSSDdGWDJzY3NyTmN2Vk9W?=
 =?utf-8?B?KzBTbFNWd1FjQ0g1b1FFSTJGRWFDcDBreHRNWWEzWjUwRWhSM2VMenBoZ3Nh?=
 =?utf-8?B?aElua1UvaUk3Wld0dGtNenh0U2lvSGV5R2h6NFljelV0ZEV2SFlqcE9CNm5x?=
 =?utf-8?B?K1QxaHhXSDdVemxJV1VOWmlyZHJCV01zOHQ5ZXlBNWZ3OG96L2dGY1hxUWdj?=
 =?utf-8?B?eDRlSFlOSCsvc044SlNJdFhwektLQnBxWlBlbkNpUHdWWWFjbklMa0dTSzJY?=
 =?utf-8?B?bkJSSEdVNDFXcWhtUWI3OXc2SHRFaG1HRmxXUGVhZmZJMnVDalJPc2k0L0lE?=
 =?utf-8?B?c0hGbWhEUWFSMGxMR2RyeGtPc09ZUGg4KzVOZlFjNXNPeG53dGNJTWNBQ2xu?=
 =?utf-8?B?OEVnL0NuQm14a2xPcUpzNUsycis0NVNIU3k0YWtyNFNGOGFRd1hnZkswRWhn?=
 =?utf-8?B?VTN4STJSRXRZblFmRnM2clU3R01jamNxQVpIWjhTdjNOZXlpYXhUNXYvbmtL?=
 =?utf-8?B?NllQR2JzUU1ONm9JVDUzVGdybExnUjdCc1RENUlEQVhUM3B6M0pWeFRtYjJx?=
 =?utf-8?B?dU83ZlVsbnJ3OWFrbjczaVV4akVsb0FZdk9KS21tWnhWMkJaN3NTNjBMU2ps?=
 =?utf-8?B?emVyUTE0S1NxZXVYTmYyYmJaRHM5cXdCSHFsS0Y4Ui85SUZnT2t3Z25NRWE1?=
 =?utf-8?B?U251WVhodHpZWDdFc1dwUDhNMjV3YVRUUCtCUm53RzVMQ3FvZ08rQTZlWDYx?=
 =?utf-8?B?TkExWlZPWGd0UXJHa09DUm5KK3hJdHNFejNiRE43dzlKWW1SS2diZUFseUxQ?=
 =?utf-8?B?M1RKbnU5Z0VCb3pwdnZQeERNZm9jd0hEaEIxREQ1aXRoekU2aFM2SmpIbEYz?=
 =?utf-8?B?V3BkcEt5VjlDdi9PbGR6MFlhZ2xTQ1JEREc5bTVIYldTdUZUdkJtNSthS3g4?=
 =?utf-8?B?a0pyRUJDdEpNNXR0RTNQTGFDWlMyTElBSU91cU9KSWE3ZW8wM1kvMkpEaVRS?=
 =?utf-8?B?L0tqYWVjdzFTWFd2c1pEcGc3ZFF6cjV4TTd4bVhOQ2hRTFdHb00xNE9zREUz?=
 =?utf-8?B?NVpIOWJTZGUzOW5rODYyV21sT2pvZFFHcWRuL1AwS0s1cG9JOExSQT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 082f073b-ad99-4363-ea2b-08df55c6d6ca
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:20.8833
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cI+dapsfB+4SuoR/WVnKzkh2frdA7Qb3NrCImjloTHU/m7FoIEMsW3Q2E09kdzsg3zuqKCQQu8HSHdAiTpBbLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR02MB6844

Properties that span multiple lines should be aligned with " or
<. Update the nodes where applicable.

Fixes dt-check-style from continuation-lines warnings like:

  samsung/exynos3250.dtsi:472: [continuation-alignment] continuation should align to column 39 (to the value under <)

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250.dtsi b/arch/arm/boot/dts/samsung/exynos3250.dtsi
index 93ed532133a8..86a229c2d14e 100644
--- a/arch/arm/boot/dts/samsung/exynos3250.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250.dtsi
@@ -470,7 +470,7 @@ gic: interrupt-controller@10481000 {
 			      <0x10484000 0x2000>,
 			      <0x10486000 0x2000>;
 			interrupts = <GIC_PPI 9
-					(GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
+				      (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
 		};
 
 		timer@10050000 {

-- 
2.43.0

