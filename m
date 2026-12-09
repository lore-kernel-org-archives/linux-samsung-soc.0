Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801676;
	b=hYKop3Xo2aXCO1GDMPCM9mk6bRxlHyFP+FC1SwI4srEEr/Tg6NPYPbLhsELm0aW3PhoL
	 n+F+rCQzrJBmCuTEkWVxf/3TIZn0sawPTsvYJpH8l33BAPbNjwc73+VOUKowJkQQD7X5P
	 zklU4NkUj42Ix/Cqze3DBydTvEtiGP66JRmQrTaKmnzF4IdhdO1wpLDcdi7YaZexJjTbR
	 7qC2+Vge0rBVVIDvLOsCtNrM5UylAZcmKFaSIMBlMGeZHJKNx8os9zMcpb6w53BSNlrH3
	 k9Yliap1ta/qCzHMnzeE7k2mNiTVryPOfcPetcn2eHtVrv/2qK97nrv6Byh0Ph1aGbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801676;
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
	bh=B2Yb8nxcIyCDHPi6oqSQYEoEY8FCfhdQ1h0xSMNDajs=;
	b=C7Iv3y7Igg/BlwzHZl0lDr1hzek3039dywdzyfHjLjForm6ZxCf6FYcuaqenglIdUs0S
	 45mrHgrcmBy7yuowayfFs1FN6wv7iBnadZOmqYWvmjLLeNjvJmbU8pN0ZGvB1p59/DNHB
	 ttwUtFkqOgrc+WE4Sy+/hss0o3fTqDFVBwRUqyigyvqnupOMu63WOGvDb7peuupFP0qlD
	 AJ8xHGE4bSYBwFcrLnbUUnVoPPis7gtfmlVAsq5ApFZdgJASsfsPpwwhj5Cqfps8Cf+L3
	 5aklridPTZlwlhijwsD88dUPDhyIe12qRdMRHJ6/Cp3fZJmcUHfBzU2OGxEcqFiAuvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=E61wsaaa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.43
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013043.outbound.protection.outlook.com [40.107.162.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5ACF606A685;
	Wed,  9 Dec 2026 07:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5ACF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=E61wsaaa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K33NhmxGeV3+0lWsBklBKcf4fEjH5FhhcdApVnkL2P7qqtYxFaaBkleAhjr5mUZC6OjQiMhlWSlKNDlSi6mFG20TeGpZ/xSoX2pGjhQ0gw9l34J/L0Z7u5xDvX4vgk4LPmPPjIq/euBwamr/R76M322bP3tsKd+q9bnt8DnDgCId0feFeb2/ZU+9BnTVsM2pqQFkYOCkHzgDNEmn9poE1tDsMl/Py47rFmamXWqsomTetrpUb78SqUtQC7HqyrPEJxut1HpyLsQ0qtRC1NbWuwMdJkwAbpUmCcjOfTRmvqBwkIugYXC8Z/AN4+9LEK7GU1r6bV1hALoqgsSKKGtgiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B2Yb8nxcIyCDHPi6oqSQYEoEY8FCfhdQ1h0xSMNDajs=;
 b=vH/kpJTgbJouuvWdG5jSXivySrsvz9BC8WmMcOU2ffnN8sc7XTm0P96P5Q/wd9mj80k4IbrbQ45EBy5f/vkaTR4io1xQ1ck1/A3IUi+XCZsCdA/b2uJKGI3ZH8J/OoPX4lszuZ+3h/pkz9+I7wfSRC8ERtp2g2P56Eh2CZlvOEpEPsbpZZWTthVYrnThi6hyjtG8YqMGc5eNI0hFa2E3UT20E90sMCdYUI7Gwi9zUX6/AYo8qmU7vgFWkzeDcouo+jw+8bCIkCDnXLkmGqxtul5k1fOCheFid4A/uTArOdnAyFekgJbfT4k02dBNyUNoWsduzqvBkviVGzxGquJrXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B2Yb8nxcIyCDHPi6oqSQYEoEY8FCfhdQ1h0xSMNDajs=;
 b=E61wsaaa8MD6BxFt0bZBk9h8jJf/YNjMANlpdI3RW1xoHtecUz0EbsqT/q2KnkkbUh8Irc1CkzmXS+dOxkvRIF8ob4ynup7dQp5csNJRGJT2amoCKYZxApVfcJtRpNqeEHT2hnpWDouUuozUX0YrXqv1nKsaJyJWHpX5HFiIlIg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DBAPR02MB6374.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:31 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:31 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:13 +0100
Subject: [PATCH v2 10/22] ARM: dts: samsung: exynos3250-rinato: align
 multiline properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-10-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=825; i=henrik@grimler.se;
 h=from:subject:message-id; bh=llsvdw3B6maIEuizBPMYv3d5/ZnEs1mfLBt34Bmfsk8=;
 b=owGbwMvMwMW4gT3Pk7swMZvxtFoSQ7YkS0KHzq75Ui6yQXXHg7+t01P6Er2/yf9LlM8SRoWcY
 h3nVZmdjMYsDIxcDLJiiiw69ZrrpnfKp0iufHQWZhArE8gUBi5OAZhIRCP7/9x/1S02OxTPbmZ5
 xmkdujPyjXVXQ4r1XxGP+fwtDSv/sh0vvPB2h/l6jdvvV89/bR+9kvd+UKLEnWMr3IN5584XXMD
 bVcXy/vd/hqTft1zuccmG7TD15JKfMuVBi4S5UOBc5U7+jHMqe2zW+wZOTdvwkvmu9a6t8n6vJ8
 9hyX+pujo67Efr5tCmPwuF9orr81pPWe98ivELa8T3vdN3N6ayPeWtNb9/WlOXMXx32C2jW/3H0
 pKOTxG57httX1e85VrgtS3czo/Z2x1785n79RjVw9Stzpb5bZD+k8hsX8r/zufqc8fetYYHNtz2
 drJoq+uSlmFZ7zX59sabh9MXJ3LtWcJxTSRY7Fmze9EPAA==
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0032.SWEP280.PROD.OUTLOOK.COM (2603:10a6:190:b::6)
 To PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DBAPR02MB6374:EE_
X-MS-PublicTrafficType: Email
client-request-id: aaa17fbf-2027-404a-95ab-e897847d679b
request-id: 345a8bfd-76a7-4327-14dc-08df55c6dd35
X-MS-Office365-Filtering-Correlation-Id: 345a8bfd-76a7-4327-14dc-08df55c6dd35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|376014|11063799006|261009223027099003|3023799007|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	QS+z1hawMqEA5857P17h6BB2owVBABVc/91JHnOUaAZ3Nb2f3tOoStEcemxzpFzjjnd43twvOZH3IdD3mUuxGUbA6YiWyOveo2tre3AukdTIv32reEaPyYthP5/431DtdwAYb/JXvXHQeX/Z9Z8YLbBb12pzhmsBz2bqUXyOe5ZRneNcX/feIrWWrgvbxXA1FYI+zQMt/9PX0uJ5IixguXHtlMedIg6gMtUdcGvz5MTtv1Lazye+u1v852knpKpzi4xGBPe+sqmUlTwPxxoZXuN8HTGQu8pn+F/M0+7HQ+/ylywvbBuz5zCClldQMoVcQJZlScs0votK7FRJSgAGtdlUz+6bEi5C3M/q3z4jZ4fJ+mvSQjWxedKVy73bvnLga3QLrwuhIKhMmHGCy2XBK3gxPvAIO5vr1xLk/g6CnbjdvoI0PwbTBLzt9yQo8iEuTn6s2dQIPCKxTsU/51IHBWr5QQHvlt5Blgj7lwjW5rQhRVYch4VCuaATAVRX7oo+jCQYk0WPGg2ptOCLbDGVyt/xr/9J8GGi32P7tHnsAth6kIfLTFxH6PD4EqPtNa6m1GX5DhEuGSw81zQi4VYJxI8dixMdSKBQrc//VBvS8r0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NGIxdXZPUGNsV3c2Q1IzRkJtUnhhV21GT1FHK1lrZUIvbmowSi95ckpmSlJv?=
 =?utf-8?B?eWJoMGwraVlTeVRicVpkMXIvMnNvb3FlTVgrdXlxcnJXYnJqM3NVeWdXaHBU?=
 =?utf-8?B?Y2dNNXMvbkZ1dXlNTVcxNzRQVTh0UVNzVXVJYUQ4OXkwbS9TZ3dtMlRsbS9I?=
 =?utf-8?B?UGZpKzVxWS8zaGZ1NkFxYnZCV0tmdzFZQ21BLzVidzBDajRjOGR2NVNmcVFF?=
 =?utf-8?B?VUR5bHoxRmZEN3l6MDZEZjNvZTk4b3NDZ3NnZXNjblhBam9CWVFrclBZYkFn?=
 =?utf-8?B?Umw0ZEVMSWhiMjBQSGRsYi9kSy9uM0VmSmhHRUdmb1l6Ly9HZkp0YU5pdm9n?=
 =?utf-8?B?ZWYzZEtQM1ltR3FQWjdWVUg5ZCtVSGp4dzEvVHdCbUJIaU4yMVRyNVJUTlE3?=
 =?utf-8?B?TlM1a0JOb29YbFZRRnBHMGdjQWk4czhSREl2ZDJsVHZLU3RGS0wzanlEZElO?=
 =?utf-8?B?YWtjbkdtcWRkQzZOb05zR29MVFRhOGlISDY2aHZjcU1XSlNmRkluK0d3bm9l?=
 =?utf-8?B?NlVjUHlLT3Bwa01OaG9ENVVWTXg1QnY2alhEYjNPb1M2SjJ1emJJUHZMMlY4?=
 =?utf-8?B?bjJrNkcybjN5T0wwQ2xjZW5iZUpDcjNSVm5DUE1ZRzd0eHFIcmlhM09uTWlC?=
 =?utf-8?B?eVQzbHFNTWdCZk9RL1ZYMURKaysrT1F6Wk1sUm5HU2g0TjJ1eEhUbHlnekNH?=
 =?utf-8?B?NjhpVll3b042YkYrVUdZN0FncnFjR1FmdTZpcUpucEIvN2tONXBNb1pCRGsz?=
 =?utf-8?B?SHhndkdqYmNRWTdkZUIyczJ4bGpRZ0dBMFpXdWNEVTYzVk1tNjVrbjQwQWxC?=
 =?utf-8?B?L1A0MlJNS0Zza3dDcWhtRzA5ajVtbGdWZWVyeG9OM0lyS0VaQkUrUFNkRk9N?=
 =?utf-8?B?aU1PK0wvM0laTnlBMWJtWmxvNGN4eklCT1docERFdFJ4QmRxaDdDc2RCN3dL?=
 =?utf-8?B?S2cvMTFwakh2WmswYmhGbmJVcnFIcjZIc2wvOFd0WWJlZ0dSZFdTcVdBYTlx?=
 =?utf-8?B?NnpTV2xzTTQ2QnhmTUtMRkxncVVHT0d6TVkySUExZDVCVG40ZGhZZjlmZjFN?=
 =?utf-8?B?WVhIZXVNMGtnSHV3Q0g1UytzTXR0NnZLZ0U1REJCR1BXRlVGQ0VvMWlhU3hD?=
 =?utf-8?B?REFrZjNUdFE2K0hKZzBoOE1ET2hvaXg3Nm1NMU1EYlVnM3hwbzI5VHpuWHp5?=
 =?utf-8?B?eTA2NmxvRFg4czRCRDFGTk1XWnhvelNrbWJsU2dSMXBKZWdjTlFubDJBcExa?=
 =?utf-8?B?S3NYQ3hDQjZBZDg5eDZKM1kyZ01nWm5SWVJMVjF3U2lXczNHbWM0STNNQTQ1?=
 =?utf-8?B?dW1YRkh4UEdkS0JoZkJ5M1FoTU9lMGpaWklRWCtvZG9zRnBneXpsRUsyMHVE?=
 =?utf-8?B?M0pNUmswZy84cDJLbGZhZm81R0JDQ2pjbFg2ZGVFRFk0SEN2ajd6RnByVjd0?=
 =?utf-8?B?aGhhVkxEbDBXamhGdmJ6RURmRitJaTdjenp5WThTenQ3ckFnb3Q3QUU4dTFB?=
 =?utf-8?B?M0Y5bXlMK1pjMlJKeUFJcUJCQTBhazVISjdrVkNIUythdFMyTFRmM050V2cx?=
 =?utf-8?B?Y3NaN0F6cTUvMnQ1Mndkem43SEQ5YTNaYjVORFZSWXFKKzRZUkhnOXJqV1Z5?=
 =?utf-8?B?cFBrOUpXcGdTZ0lQZXg3djNyK0tLMkdjQ3hEd1FNVXdVM3IzdEdvUnBDcEMy?=
 =?utf-8?B?M0loeW9rVHZYMlZvMzZ3NTVVQXpHVGpLOFV3K2t2VHlqVWxyM3djUmtRWDhJ?=
 =?utf-8?B?MWp4YnVIVVZuWVM1Z2tkelBXNit0b0hhQnhpOXplMUw5eWk3YWI0S1ZyelJK?=
 =?utf-8?B?S1BlV2pka3pveU0xTFZrWHFNVjE0T2JmYU1iSmVLaklDTi8yRFpLSmovSlRr?=
 =?utf-8?B?MFNpbTNzazJ6ZWdOcXZCZEU4dnhJSXlEaXVPVy9pZnQxZXhaUXlqKytmQlFk?=
 =?utf-8?B?TkhhWTdRUStIandjNUdHaXhqTnh2MWtLb0pRVlplSXRVWWtwQXdpZU04UzAv?=
 =?utf-8?B?cUdQN1ovNDhXejZjZzJPb0dLTHRFYWo3TEhwcU90eUllWVlranNidHo5c0I4?=
 =?utf-8?B?UE9uQmYxK2ljVFhTaXhGYUVIODNIbFI5akNpVUo0Y0l2c0k1WDI2Z1dIYXVw?=
 =?utf-8?B?VTBZb3RWYU1ETmt6Wmg5c2xJNnhkYmVZa3haQ1lSbUdpOCtwRTlCTTVWOUxT?=
 =?utf-8?B?Y2luaWkrWjVWQ3lackNwcUxWVmhQNFVSM1JTUElzOWN6NTJNR3hqQzJEdk41?=
 =?utf-8?B?cW9INEpKZy9hS0FrMEgrWUN6c1drMzExdXdLckNwd3hYeGlvalpmRzFjYnhF?=
 =?utf-8?B?eVBlOFJwaG9DcTdXOWYvWGJHR2wxdDdUeHNZeFFiMk1LcXQ1ZUl4QT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 345a8bfd-76a7-4327-14dc-08df55c6dd35
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:31.7133
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ocK0QpwwH0IzzMbzKBhS2JeMu1lDy/zjdjOgldvdQ//l8RwdaYrsgVBj0xGl7hP4XP2/1lQY6YFLchxAKvpVgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR02MB6374

Multiline properties should be align to the openining < or first
". Fix it.

Fixed with the help of dtfmt: https://codeberg.org/whame/dtfmt

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-rinato.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
index 38740e771b1d..8b28857aa182 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
@@ -296,7 +296,7 @@ s2mps14_osc: clocks {
 			compatible = "samsung,s2mps14-clk";
 			#clock-cells = <1>;
 			clock-output-names = "s2mps14_ap", "unused",
-				"s2mps14_bt";
+					     "s2mps14_bt";
 		};
 
 		regulators {

-- 
2.43.0

