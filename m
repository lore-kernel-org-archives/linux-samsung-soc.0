Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632706;
	b=CsduQjmpGw5rYj07lfCMAzLdWg5RPxmvyMan2sOkKwivW/VkeF+6JfaNRsJPvj5zBR28
	 gOQ0stchW+Tob1uu5a3MGgOhqt4jcwncJS8RiOouB6pxYZtGIV4ZriTftz2sjKjpw0f0u
	 LLkUNp8aLEV0xzaLxEHh08jz3NsMQHr03Dy4XIwTZ+uCKiL9z5/y+NtkQCVMagC00XxMB
	 NDlYXOseoRMBenBU2Qy/t+BG9if7YvmqK+n3XjMGQw+gQAWtl9We4aUdk/WkmxlwQG1mX
	 inEwZL7AybswYZ16/He4XJxasuax78sZov8iXWNBB4jDnvVE6gHff6k2G527LQurtXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632706;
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
	bh=zVosFVnQzWa2Zf3a1vgbUhhyzNw0E9dodc4ZbJ/DNb0=;
	b=fPxVcwaNBUyZoX+4ZWNNzw9hITnhCqaQc+SRhlcB0pwbpz+vEuZBneqeGF4KQeK137/a
	 PZeAoWMaNqAocKxtvs1FMkrqYCQ5gF3J1WdWbZmWVYKtz/o6jJVdGWcauebwx7/PPZ0Rm
	 fd5EaXqYg/DkAykDPRV/V9vnEp2hxdYeto9uxu1V9XQG8ZOdtALmlA7vL3Z3HfleA4o3Q
	 Kvv5xQqX5wVrGlhScRtlz5nnoanKYdnB6Mqa/OeNsI46cLS9RXIT9mUQmfZ7rf/AAmzwC
	 spo+cIh6f1F7aaobDMEGeFy2F+8m1Jfa3vpVgXMcF15xrDz9uNd7CXTUIzLdBjBDTJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=FRp7GCfB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.33
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010033.outbound.protection.outlook.com [52.101.84.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE89606A322;
	Mon,  7 Dec 2026 08:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE89606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=FRp7GCfB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BNNAi95oLZ6GMRSzEPRvo84SUyXf1j9Qa4zl4BNxDB06zG54qYzbDgXfYN7vt9u2NceN4V0KfB35o+g107YgdWNcRlHexMQcVNeXfXzMFuwmmo8hCSXiPQ0tuEWq1nwptmcV8qBp8NqMI0VzMBV3uN5IZLYXjH8RgcwuDtOwjAurslQHiG8DofjXscRY8HNLfcg+pv8v+D1waZhs3w4u90VT/kmxDvFnutj8Va0rhIit5/P1JUmTminxao4wWCVi5t8eIeGeLnWpesbqZ/Xsg/s/Ge/QvHnCd/Xfnv7m45Pb9uoaQrlEzMtHBGEEx/xtUBV4e4p8R0bePyOOLf4sDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zVosFVnQzWa2Zf3a1vgbUhhyzNw0E9dodc4ZbJ/DNb0=;
 b=ooAoYQd3z0MLXIttJeWbOMj9/JYOSNp2tMwmEq2/sL5Sy/tJjI3WPmXkysYHwj/vsxccLlP0mPoXv/SphZRBbL6K94BtH7axFWYWGwUJxwsvKM5PxpoSuW9PrL8NvJZuqwo3QbrmyVQNczJBet6h9ElX3NKv+lGFlh8D4XQ6FZU3BX/9DUv1u25zQwfXiVxf4NCt6BpyPjGO/wAkISWQ0kEU5dUFOaDYFkUbnjXFwq2tr6JoDZVFAbSVszOHi4tzvgABOFRkOBsZeH3LDVu2m6R+YRP7kuaxhZ+nPG3vvoNdIjKBWo1lNFBdKOFvE2ryT/C3LfwmqE006EC0vNQgqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zVosFVnQzWa2Zf3a1vgbUhhyzNw0E9dodc4ZbJ/DNb0=;
 b=FRp7GCfBp4k9FLY601srkkXXgPCbFBorgNESBYWLvRDCBwTu3xkwz2exg/OdfVubjSz3339cXVaKMs0OxGNczG73e9SnhJCdXxIdSAjUCSDUmxjLyWCPGAjIKhhVjj4C4djcZkL/Wg3ewAAqNFULLPV1KZ0GcewgrriF9LhB9IU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DBBPR02MB10842.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:38:24 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:23 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:28 +0100
Subject: [PATCH 15/22] ARM: dts: samsung: exynos3250-artik5: sort all nodes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-15-d703c6e16ec3@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4684; i=henrik@grimler.se;
 h=from:subject:message-id; bh=iO2YhvdOFBOGcvE2NzI3ABum+g1lud4vqH9jfTqRdR8=;
 b=owGbwMvMwMW4gT3Pk7swMZvxtFoSQ7ZYge3OMKcrn7v1tNh3xAY28J71z5904tjNk1xH1s4RE
 7x21GNzJ6MxCwMjF4OsmCKLTr3muumd8imSKx+dhRnEygQyhYGLUwAmsukK+/+IMt/ypI7DWzQu
 zpk9f6dlT6G1i0BeGINM7qaMvTvdg6c9tp7RIyP4oCPrN2PHVaVYhyrlJu84l6qPiS/U9scHXmN
 /evFt9ao/zL2eobYOVeK1DcHN584uWvRT0MJ+zZLCK1x/rItqDodUhv9+lsvIJj1ZOXSqaockW5
 V+UTdDQwq/isvMjXMZ+BQNWrVdbvTea3zzo9PFfquYWxtz0sSW596Lj+22XsezLTO0nd2hr1Z4/
 VnOWSc2KtjzFyzU2tRmvPnW/1i9hdIqAXveM31S26iU92HBlBteNae9RL4/vevsVfrRbfLCG7EJ
 yYFLBRyrktKn/FkWJsjdl2Xp+GhpeFWbbHh1zzyHtQcA
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GVX0EPF0009E311.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::4a6) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DBBPR02MB10842:EE_
X-MS-PublicTrafficType: Email
client-request-id: b36475b0-dca2-44e4-971f-2a2b87d43c44
request-id: 02ff993b-7715-43c8-aef7-08df543d7476
X-MS-Office365-Filtering-Correlation-Id: 02ff993b-7715-43c8-aef7-08df543d7476
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|10067099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261026121527099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	S9XwpzEqjYqdYJJ9qIL423YwO5WBJwh46SlEJaIvtz39qPvinzppOBxmjDpnFBkeeO5m5cUhvgTWa0NhiegscBetcJr3c1Rs+iLAMnu0pekgb0zpC2wYIL/oiic/E5yzyUmWaLtdu1YJegUN1SYBP9DZp8UuApDSY6ewwGOXfs6o7QjjUgh9Yk5A+A8fdQh8poDbKZhkW13Du72u+++nhrgaT+B4SLOSru1Onm5rIJeI0lUULuBcSEKWKfvpzEVhj9a953cJrVYU9E/ZCAaWGOSyyYH0rgdt5eaAJQ04MAwqLB8H/+CWrgrjpWiWdQ1uNPjWhtRyI9HMAPEZgwf/mKfNLALe+0aJNKIOXG8XUbLzcbELn+0QjsmwmKOHBfhL5xkTTzMs2K9hP+sKHtDoE+5b/xsxQvrUSdOGnVRs4ABenSV51zq2LmcocS+2WMU3aJpXGSXWGNKN+WY/+HMlra3U4Ct4iNSPYrArGaqADDmvwICRrIZKm70erxYMVLeITtDFV57aQWT0tK3UIh0QS9z3r8FUsNVkx9Al7giFigyCAySXGZfQNrT17Ygln5SSI4EP5KJeviUyZtdJUmvFxF0JlLoGlcvHyziu/3tKhpSXVACvnk5gtyChxp4tbB4wME7l60ekGkxdD6u3SSBEFYpoTrgB+pKiaJjanU1nY5Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TmFIK0hYM20xQytsYjRGMXYxV3Fib3pPcGJmR2w0Tk5Xc1Y5NjFOME9Gd0c4?=
 =?utf-8?B?ZnhVbGI2WHlUcE5KR1FtRGhVWVlGcGlwVEJvRHQrOVFoNWVhSDhRbm5RVWpF?=
 =?utf-8?B?Y3dBeWwvTk96eFVjeTdTVzQ4VUl0S0s1SHpmN2k3VWlBdm0zWGxzSTBDZzdo?=
 =?utf-8?B?TWtGK25Ya0RLeHEreDVOYUJ2eUhidmZZbGFzQ0FUSTNxKzB6MTZpZmFHWWNR?=
 =?utf-8?B?MndDMzE4L0toMjJQWmdNelA4L2pGM3plWjlVTWc4Z1FTcEI0emxPdkRma3RE?=
 =?utf-8?B?bVpUQi9oWE1YV2NIY2d2QzRFdnJJN3BZdzFHZVIvaGV0Z1pYekhxSE5yek9t?=
 =?utf-8?B?V1A0MllGSVJnYmo5THFyWHVWc2xRczNBZVQycHdRL2JvU1dsN1R1c3Rhc25a?=
 =?utf-8?B?MWpRZDlwTWVCWmZUczFxc2N5YnNkZ05FekhFT01UZ0ZkVlRSSHRpVDJtKzRC?=
 =?utf-8?B?WWg3ejRIVHc1MTVlMGx5bWF5ZHRSalhNRlJGZ1FiQU5vUjh2THV5UlBJSjZl?=
 =?utf-8?B?aEFVWnM0MXp0NE5QUDJ2L3pvYWVraDZTRTJzemVHNlZYUmErODA4ZktpSlhq?=
 =?utf-8?B?WTAxZEhMdkViOGc0RlRFRXBBcDV1VXVibW9WMHJmZUZnclcxRXZpMDhITEh5?=
 =?utf-8?B?UUQ5dUNNbWVIZWlPeDhUMWplRGVXTzh1SU90THZ4VHI3WERPbjQrWEZnL3p4?=
 =?utf-8?B?NVFDNkdGN2hjc1A0MTN5WWdwcktPV1hHVWJrMGVkRERibmt1aHBKL1VRcFFS?=
 =?utf-8?B?WFkzVjNLUU85WGZCb2pkVEo0R3pLOG02eXdoTUZGa2wzVER0c3d3OEFYbmVX?=
 =?utf-8?B?TjBDZTYzdVFZSkYyRGRSS0hrcGRsT1h6TG9qU1RVQWkyQkhJWi9xNktYWGw1?=
 =?utf-8?B?Q0NiL0x6SGpvdEdXRTBISW9tSlVsTk5WQVJQTlhraE1yRDUwUSt1VGF0WUY1?=
 =?utf-8?B?aHgyWUlva2tqdGdrcnJJVk8zMm9jbHRqVmhxanpWVFVNd3JheDFRU1REeG4v?=
 =?utf-8?B?dFhxbE5XcUFiWHdhbkpoMTlZdmtCQzUwdlNGeFFuV2RzdlpaN2VkNUtHMUFG?=
 =?utf-8?B?aVBXRnhROXdFdXpNMVVLcVRKUDk0MXgrNnhRMkhUUlFncFVJbzA2V3BVbDBt?=
 =?utf-8?B?azYxalFiaXV1bFdXWXJxeGlSYytkWFp2Qk4xS2d0WlBKYmRMRkkzVTZzZ3Rx?=
 =?utf-8?B?Ym9jS3lUSHdReFkrQi93OEx4WHhhVFhxK09WUG1TTUJSNDB1OFQ1azVwRVI5?=
 =?utf-8?B?YUErcEhHRWUzTndOUW5HSHJtTzVXTDJDYThuK091NzBCR2NUZE15R3AvWGlR?=
 =?utf-8?B?WlllUHRSYVhEc2FKcDVCT2pRYmJiRVJDMHF3dUgxbEpZZFl5eS9IU3k5bVdW?=
 =?utf-8?B?NjBhRXBEc1NBQnBpcjJnZFFQdC9qOVplVHpydk9hZDVaZlNwbFlWd2FFOXM1?=
 =?utf-8?B?b1Q4bUZZYlVwemZGUlgrZ2tSczB5Rmt1aDR6aC83NjZhUklZRTNPeXF2RXd1?=
 =?utf-8?B?ZWxJTEgwS3FmUGxmZTlmNy9pMm53cHlrWjM1ZXV0ZlJZSktXVWx2bDNReThh?=
 =?utf-8?B?MEV2dHZTMHdCZE5rM1FSRGg3b09Hb1VQYlNVQmViOVpjdHRHa21XU2grUkdW?=
 =?utf-8?B?Q2pOQS9NZEwxd0FYVXJPdCtPYTA2ZnlWaEZnUlpMZmszM3NwaGhJN0J0bElT?=
 =?utf-8?B?TnFUWmZsVDZ4SzMxTnh0cVY1WTllVnE1MGlEWEhtZSs2by9NUzZSUXU2d2Np?=
 =?utf-8?B?ZzFuK2RmL0JqNGVXQ3hlKzlMYUcxaVRnOXFIZVNaeWx6a3l4UEk2bzFMTG1L?=
 =?utf-8?B?SE1BaXhBUDV4NkJGN29CYVVvTnA2ajYwZ0xQcFBmUys4STVYV3cxMHR6ek1n?=
 =?utf-8?B?VTdyVFY0VWpYY0NaRGpWWEdpNVpKZnpxYWF0UlR4bFlVZEt6c09ndmNwUStw?=
 =?utf-8?B?dDNyZEVTWk1mQnNCYkJBRHl2cHhzbFU1ZjY4ZW5HMmlnMUpOLy9zeFRZbEVw?=
 =?utf-8?B?K3FFVjg4YkdCdi9PbWMxWXVpK3RaV1lpTWFSSDJnbVJsV1VjZVhEa1Z2Q2th?=
 =?utf-8?B?NDdrZytNczNqdlEyNW1EVlJlcENrWS94d2R0bXBoem5MaytwL3FSdDJkb3pL?=
 =?utf-8?B?RWZMMDlFa283YWtnYnhRS1d5emtYNlA1Q0N2aWJDay9PYXh4MlhXNU82bC83?=
 =?utf-8?B?WE9zQUgrNndDWHMyVW1xREtEeUtBR0FYZFlzSmhpTzBxc2FCNXE1Y0pVUEhs?=
 =?utf-8?B?M0FJM242UDVtalJ1QTNNQjhaK0tMY0VYcEQ4a096enlHSXJYYjFUb3A2OHZp?=
 =?utf-8?B?ODRINVp1M091UDlUYW1KMFRoQ3BsSDB5MVIrbVgxOG1pVUdNanNXQT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02ff993b-7715-43c8-aef7-08df543d7476
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:23.5944
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JkOuVOsP7nPMlI60gXrczyZEL6e1QFwlIG5vjZQvCIbTMSv2Mc3EVxYiPX8glvYSGvLLgJpaPP0oPw0jWfdGSw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR02MB10842

Nodes should be sorted by reg address, or alphabetically by name in
the absence of a reg. Move around rinato's nodes to achieve it.
Fixes warnings from dt-check-style in strict mode like:

  samsung/exynos3250-artik5.dtsi:384: [child-name-order] child node 's2mps14-irq-pins' out of name order
  samsung/exynos3250-artik5.dtsi:389: [child-name-order] child node 'bthostwake-pins' out of name order

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi | 112 +++++++++++------------
 1 file changed, 56 insertions(+), 56 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
index b05ee1acab0e..05095b210c52 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
@@ -26,16 +26,16 @@ chosen {
 		stdout-path = &serial_2;
 	};
 
-	memory@40000000 {
-		device_type = "memory";
-		reg = <0x40000000 0x1f800000>;
-	};
-
 	firmware@205f000 {
 		compatible = "samsung,secure-firmware";
 		reg = <0x0205f000 0x1000>;
 	};
 
+	memory@40000000 {
+		device_type = "memory";
+		reg = <0x40000000 0x1f800000>;
+	};
+
 	thermal-zones {
 		cpu_thermal: cpu-thermal {
 			cooling-maps {
@@ -98,6 +98,44 @@ s2mps14_osc: clocks {
 		};
 
 		regulators {
+			buck1_reg: BUCK1 {
+				/* VDD_MIF */
+				regulator-name = "VBUCK1_1.0V";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <1000000>;
+				regulator-always-on;
+			};
+
+			buck2_reg: BUCK2 {
+				/* VDD_CPU */
+				regulator-name = "VBUCK2_1.2V";
+				regulator-min-microvolt = <850000>;
+				regulator-max-microvolt = <1200000>;
+				regulator-always-on;
+			};
+
+			buck3_reg: BUCK3 {
+				/* VDD_G3D */
+				regulator-name = "VBUCK3_1.0V";
+				regulator-min-microvolt = <850000>;
+				regulator-max-microvolt = <1000000>;
+				regulator-always-on;
+			};
+
+			buck4_reg: BUCK4 {
+				regulator-name = "VBUCK4_1.95V";
+				regulator-min-microvolt = <1950000>;
+				regulator-max-microvolt = <1950000>;
+				regulator-always-on;
+			};
+
+			buck5_reg: BUCK5 {
+				regulator-name = "VBUCK5_1.35V";
+				regulator-min-microvolt = <1350000>;
+				regulator-max-microvolt = <1350000>;
+				regulator-always-on;
+			};
+
 			ldo1_reg: LDO1 {
 				/* VDD_ALIVE15x */
 				regulator-name = "VLDO1_1.0V";
@@ -278,44 +316,6 @@ ldo25_reg: LDO25 {
 				regulator-min-microvolt = <3000000>;
 				regulator-max-microvolt = <3000000>;
 			};
-
-			buck1_reg: BUCK1 {
-				/* VDD_MIF */
-				regulator-name = "VBUCK1_1.0V";
-				regulator-min-microvolt = <800000>;
-				regulator-max-microvolt = <1000000>;
-				regulator-always-on;
-			};
-
-			buck2_reg: BUCK2 {
-				/* VDD_CPU */
-				regulator-name = "VBUCK2_1.2V";
-				regulator-min-microvolt = <850000>;
-				regulator-max-microvolt = <1200000>;
-				regulator-always-on;
-			};
-
-			buck3_reg: BUCK3 {
-				/* VDD_G3D */
-				regulator-name = "VBUCK3_1.0V";
-				regulator-min-microvolt = <850000>;
-				regulator-max-microvolt = <1000000>;
-				regulator-always-on;
-			};
-
-			buck4_reg: BUCK4 {
-				regulator-name = "VBUCK4_1.95V";
-				regulator-min-microvolt = <1950000>;
-				regulator-max-microvolt = <1950000>;
-				regulator-always-on;
-			};
-
-			buck5_reg: BUCK5 {
-				regulator-name = "VBUCK5_1.35V";
-				regulator-min-microvolt = <1350000>;
-				regulator-max-microvolt = <1350000>;
-				regulator-always-on;
-			};
 		};
 	};
 };
@@ -373,19 +373,6 @@ bten: bten-pins {
 		samsung,pin-pud-pdn = <EXYNOS_PIN_PULL_DOWN>;
 	};
 
-	wlanen: wlanen-pins {
-		samsung,pins = "gpx2-3";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV3>;
-		samsung,pin-val = <1>;
-	};
-
-	s2mps14_irq: s2mps14-irq-pins {
-		samsung,pins = "gpx3-5";
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-	};
-
 	bthostwake: bthostwake-pins {
 		samsung,pins = "gpx3-6";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_INPUT>;
@@ -401,6 +388,19 @@ btwake: btwake-pins {
 		samsung,pin-con-pdn = <EXYNOS_PIN_PDN_OUT0>;
 		samsung,pin-pud-pdn = <EXYNOS_PIN_PULL_DOWN>;
 	};
+
+	s2mps14_irq: s2mps14-irq-pins {
+		samsung,pins = "gpx3-5";
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+	};
+
+	wlanen: wlanen-pins {
+		samsung,pins = "gpx2-3";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV3>;
+		samsung,pin-val = <1>;
+	};
 };
 
 &rtc {

-- 
2.43.0

