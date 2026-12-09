Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801678;
	b=aqyVHhHZMDcUW5Ymu8tAHf/hzuvEREItgtj7kdOV0FfMr1ZYi5MEMX9pf01xY9Uys8Il
	 EawJl6MdXqYsjCPFDNeP6UqtmLTBaAi+aH/YmKwc95hHV0dSHVzN1UEyTknCTAXRLdpoR
	 O0vFNj5OzVusxHf62F1yPyRpGsntVMUsUmRHMs7X99iLnU2mcvt52SZGh3J/KENsAhazq
	 72Be7AVT0Q+POE3ilisVbIbV6/KRFBeVD62EL9Xp7GpHMq7Xvy4ZaH27EbBkS+5l6FFqO
	 DFqVuFynh4w8jbfZyPIQ21/QGgmc+Lj/LyhkQv7PM6xEOXjOBmBAblWgPUbH5uUUdnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801678;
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
	bh=NEQO4p8yJUD4CB+lFLIGXRKOGqMaz8axHVg6Oj1WM84=;
	b=VgXMX2opQRU9wjbVru60Bvdk4cr+7MFCuzGKc0BtmIQDTEf9bNwsSLtQsRH3OkeTPN6e
	 XO+GwdL0oqyMZziIsLWlFxCxfo1InABRVaGqy12smsX9GSJ/nwsBgVEtSU2fO0iGOmfNn
	 iog3va2GL+JO8S8+T8riWg59ZaRsyCaJ3IOcUexcLc654oz2FUwuPJ3N+lGbdVOYF1zEW
	 V5SkzD/kfOf0JnM5o+nGeFMFL0PuUxhYNZDyCH4GefMkEuIxZqRiyNs/ABpHqd/kM66NI
	 z+LBXkjY3xxM4HpV4szWuLn9pKIfQzwZqYxh4d1xCnQsgzKEF2RWWEtqeBoLNauNovQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=AkdelF1K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.60
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010060.outbound.protection.outlook.com [52.101.84.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E85260A263D;
	Wed,  9 Dec 2026 07:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E85260A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=AkdelF1K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jRARO5tvFjIJ+PCPDLcb601ZYBnI1BRBRX1YKX4nJeyzlONpfsbU/I2hhcIaVkfY9XPJaNOuHKVgf9Ib0knyTxIW8QmYv/Qda4ViZsohJYO3OQ0LhMONzq+mV+7jGkBt/3UEphJxhDLpIcjRO/WkEWJXG7zoLU4lSBjycCCNgqeZ5cFxWIzROUw5EHPct4tN5Df25MzSlb0YeI9q3UAM+GfWortln2Ez9GmRHD4nuu135I/PJhJedpEqw9Rwb3hQ0O9c4i6Xjl2d7JYvZgoAIDtxcPolRw7UpCAdqOL9j37+9NsVoiJYSxec3ultEa3lGcjNNu1MOpHmnkGobm5MGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NEQO4p8yJUD4CB+lFLIGXRKOGqMaz8axHVg6Oj1WM84=;
 b=tj5Dg7VgQloLDq2XUQ5b2sYokfZJsj+dhzFQ+XeO05MLVO/mxCmwm2Z/+gm9lZ73vJhnMP3J5H8NPn81J2IRw5687ncaFbQJ9269OASsSx7VZ0iM40mI/6Wcne7Xhew+OPRHUNI+nudNY5d+XsVibiZA5fAA0oRNKWljaX3WM+Z8EuufkNgAeMlhz7HVhDR/ZbPKEOy5xnAPVoaeXYGRFjY7lY/cP6qBai5+OOSQJ294BXnR4VqPf2L7YSqjj16tB2W+yTesRkeP9N0Gsngtc4N3pwRQh7/nSnhnptWbCIycTBNxtWWMr3oDGkwYdcsL8kFuq7fmbhnDeV33AsiZBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NEQO4p8yJUD4CB+lFLIGXRKOGqMaz8axHVg6Oj1WM84=;
 b=AkdelF1KZHRhKdicchVBYSJ9COpQYmzQAwBpYAoRcSZwoerhuBcoVXA3kpPZMSS9+2jS7oTH6lmNqLepDVeuTC5YGR8eHuPYclK1o+iXhhLOBuqS1p1IhfCKzBiySNt+eiiHhxrIiRDFomi1wY/uLRx6+OnYiuzbs2qDspNOZ/E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by AS8PR02MB10242.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 07:34:33 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:33 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:14 +0100
Subject: [PATCH v2 11/22] ARM: dts: samsung: exynos3250-rinato: sort all
 nodes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-11-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5833; i=henrik@grimler.se;
 h=from:subject:message-id; bh=qJAYdTaYwF7p8qNYyscQogRsQZOpfk9Yk3t8Qi1QRiQ=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRhxQTV5SLDXgzPFjD9S/xkd4/Z01w2363kI
 PERxM1OXxOJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEYQAKCRCwB25JC3Fh
 a122CAC5zG6QTy+UtfmECNG9/T1GcIIpQSO7U3umVrW7RmTqsTNHTn78hzhgiZSAeXTSpUgILxM
 3c0mwEVWn8IRWws+ipi9E+MgDEmmDy0E0vWtCYtkwW9qes9MJgdzCcbm7ZdVxwJBGxRhItFr7ki
 FqwgVSgsB6wxuKGdZeBqXNPW35YR1loqko1M0stiY+P7c6vNMToPsDKR2q9oJRDG8+7pHX2rke/
 H+tWQuawJ2qS2HOm3UhDXxP/3vD5tx71me99HWqr+BgkBMbwaMIRWRorbA6MaoIaQqF0CJDi5F0
 4XsQk/YgDq8/hE5AAg3JK3usbExefU2JChOUQWQyZPGw0lTy
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0112.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:9::20) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|AS8PR02MB10242:EE_
X-MS-PublicTrafficType: Email
client-request-id: 79a8c8e9-5561-405d-bff5-1076d35a8f23
request-id: 12d93aa6-d6cf-46d2-3224-08df55c6de16
X-MS-Office365-Filtering-Correlation-Id: 12d93aa6-d6cf-46d2-3224-08df55c6de16
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|11063799006|261021121427099003|261021123027099003|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	43wuZaz1Ef82Nfj9spe//+sDtRNxWfX4GGwRuHkTZJho1LAtLzHtP4wZOvge5JJoUe+KdTbsuQsjZsR645AeCGZzJ6eWNzu7WefO+qJSJg5YFUcx5cMfPoeGpgeLGiRnS5Hv2AetgiRtGtzUdWHSnF0tv80qUZXb9w79xtdBTLsfDZIDT7cbdgffgSwTtnpkQotCoikG1i2ytOM6fW6aEusVcrw9mWTiyHxbTbUHSyYbJh5aKaFp4Q58CHoZ770EsxZPUo9Hzl5SNkbWxurJJn1CrFwGyn1n2gYwUgPIu+I5pU5lB4mxhBScUencLUZJ1BOn2JhaNKXcZ9/B5/hPMVVOLryLQMkuoPz0W3esJzyAXTvM5jEoSNzB7a4CrsTBqahP7wOyLWD6j6TKXYNbgvszIt+8sXdmqtVOmSNRutd2Idh3LtKRx27RJupAS+7IYIlz9NuAzXvj/ekj+PEtS4xQ6XOsI+w0OEW5DgfZpzQx6Z4dcdSy1P6u4prNIyETcjhp6kaA5eLYCX3lKkVeSAQrzPixK4h4tS6RNbgRc3Hpqe0lXmNETtYejg8EHi8B3DK/i5jFzOk2eRk4BrVZQAlmp8EJQWFDn3e0yZIG1holRBuBLZGSkZFlgg52+r/stwhVGIjnsL54wMVf0Qbm6j15kVR036tX8wXow/1S0xU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(11063799006)(261021121427099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cVp5UEZDZWU5bm9UOG9KY0FzL2lwRWczT0RGenZBYjY2NzdnblNKNzh1bkNw?=
 =?utf-8?B?QmRFRkRxbDk2cU1RU3ZHZEN1Rk1IaEZ5bDNKc2tQN0RTSTNZQ3dpeG1lclpE?=
 =?utf-8?B?Q1diWWpTd3l1bk1iOHdZeXUzYzg1YjZPSUxWa29NeGdPcGNhSzBabktySGdR?=
 =?utf-8?B?dHN0UjJNVlRnb1NSNkZiNEpBUG84bmRiUHR6NHNJSnMwVXJDRXlzelFMQXNl?=
 =?utf-8?B?NWRtTHlWdjhuRUhUeUdFWmwwM1hhZlV4aUhxSEFoQSsvN1N6ank1R01YWUtI?=
 =?utf-8?B?MVdZcWgwQXpaQ3NKUDdEWDJyNFNVTVBxRjBqc1RWcEtYb0M4TTM3Mm85aGhQ?=
 =?utf-8?B?ay91WG5LNS9HM01OT1BhVVlkSTUzcWFJQ0ZwZjFOQmFGbFNMU0dPZTNmbzYw?=
 =?utf-8?B?Q0NzYkFDbWxvYTJpV0J3YzVRYXBvNGFwV0lQZkJUN1N3MkFqVmNBdFU0a1Fy?=
 =?utf-8?B?TlBwbmxWL1BZcDBCQytzQ3RpR3NFRHpnWi9mQXlOVHYrYksyeEJkV054QzZi?=
 =?utf-8?B?SDA3ak82NmRMRkk1RWY2Ym5CNDhCOW1LbHJYdFhaVlM0UTREUUNjUVY4dDc4?=
 =?utf-8?B?M3BRWnRXd00yaWVvdGdCRFUrSDB2bFljVUhmRHgrbHVMWHJyaS9GekhzMFJM?=
 =?utf-8?B?a0poeEhyUTl6ZlJNYkVTdW0rV25NMVd0cG1VUDJkaW56UTlTRkxTdkgxbGhD?=
 =?utf-8?B?VkVlM0NjQk9BRHR1YVR2OW5KL0ovdmxnV3hPZlhzTkgvSzdEUjZqeEphK2Fa?=
 =?utf-8?B?VDJnY2EyWU9lZUkxSE5Wd2xHN09MK001UmE1UGxFUEZmT3hiS2JHdVBsTTJl?=
 =?utf-8?B?ZXVwRVNtQU9wTGNXUG5iTC96a3VHUGgvNGlXeUIwQk9hRUJOUGZ6d3ZPQndw?=
 =?utf-8?B?V01sL3hpRFlBZ253M0FZOGpCNlBpdzNvUmxKdUdRR0QrN2hCMk5INW0rcUkz?=
 =?utf-8?B?VGN4OU9tUmcyTVNYV3lRZUQ2SCtvZ1JyVkFhcEYwVnh4UEFWaHZFVlJ3M2R1?=
 =?utf-8?B?TVY3MHdtRkNzaG50SkFtRE96YjVmcG5kclpoMXp1OThXb2p5ZmRUeG9TRWFk?=
 =?utf-8?B?T24xcXhMSitYemNDOXVHM2FrYU92TEcwTFlkdU5CR25mN1JacDFaRW4zZ0RO?=
 =?utf-8?B?aUwxSmYyOEdaa1Fod2lNRUpDK2swK295dXNJaURpWHNkblluWWcwTklBd0JT?=
 =?utf-8?B?OFFjSExmUUZDNjVvSkxQZzdmMFl2WmVOb3R2SFc1RjRnNlV2NjVwajk0SHJy?=
 =?utf-8?B?bkErNGhyMTR1V292UThtQmJSZmN6UVkrNDR4YmRNWEN4aEo4b2NxaVB6M29B?=
 =?utf-8?B?bkZhTkllc2lFYml4TjNKaFVsc0prZHVwamYrVTJWcnp2TzVSbjJvMi96Tzli?=
 =?utf-8?B?WnpwRmorYnk4QmRRQTVtQ2ZRSmExR21heGhSdExzc28xYWthYTkzTkp3bTdK?=
 =?utf-8?B?NXJqaXdLMnJvbUQwYTZJY0xMUGlIcGJxN01nS3ZPNTgvRDZrZHEyWjhTMzJw?=
 =?utf-8?B?ZHEveDhGRHZUN2cxMk5PR2JDcVdRd0hnN0JkdisvTm5oRFc2bkJ6N0FvK1NG?=
 =?utf-8?B?WlZiSm9lczVXTVdaZGpHVVVnUTFOVTBaYjBqbFBZVWJYNnRNeStMaWtKcHl5?=
 =?utf-8?B?MnVZakVjVTdUU2EydExpR2ZTNk1pNGRBbGs1T1NrSFJYTkNiQjRHelFXODV0?=
 =?utf-8?B?bHpBdWdCN1VMdXNPV2dxeHo2RGxsQzNCMnhGeFV4ZEpGamNpTmU4UEwxVURU?=
 =?utf-8?B?cUJtSWZIaVo2V0xvWTQyRUpOOXFBUExTK25IL2EramdvRUpyeWFxVE8wb1ha?=
 =?utf-8?B?bjhrbVdjY1Z4WGI0RU04MDFpV1dDNmJsSDRyN1BxNVVBWk4wSXEyVzFIN054?=
 =?utf-8?B?UlhoT1hTQUlBa09LVmNadFliSnFyMzVESWJVdCtjaTk2eVVOWFRqOHoyL1NV?=
 =?utf-8?B?NzNWdElIT3RtZERFU3RnV3MxZjZWOWJaZWZnMUFMY0JKSlYzU0hEckxPT0FC?=
 =?utf-8?B?dGIwTVdvdWlYaWNBOXpZNGhXT2YrV0EyUUxhWWRXRGZWbHo5cG0rSDRIeTJ2?=
 =?utf-8?B?OTJzVzY3THFUdkRabE9oZWF5WnZ0RlY1UE5haXdOZUFCM2JHSXN0YTRIOFMx?=
 =?utf-8?B?eFhtOHVsVUI0OGc4RmZiZDJnUjBNZ1lIUDd1Vjd1WWM0WitCbS9BUGFnbXVz?=
 =?utf-8?B?ekprUFk5UG9FZlFZd2FaRSs4VGZ1aWF1S3N6eUJwZ3FwMUFwdWhNdU9CMU4r?=
 =?utf-8?B?d3ZUUDYzKzZQZEV0d2FnM2lnUTRPTk1IL0JSYWxUdlRINGRmdjFpRGFYQmlM?=
 =?utf-8?B?eEF1dm9keVFrSHBXc1pQbHdDMXJNZWdxNkh5dmROL2R6SVJnamZKUT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12d93aa6-d6cf-46d2-3224-08df55c6de16
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:33.1807
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 64Ru5mg5sZjD+3OLjDnStSkkkrsBBl08Hwwnqp/2lp9Qsg93PNBBz52f6TS7/Or+8vGXr6tvcBbPionsTnfINw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB10242

Nodes should be sorted by reg address, or alphabetically by name in
the absence of a reg. Move around rinato's nodes to achieve it.
Fixes warnings from dt-check-style in strict mode like:

  samsung/exynos3250-rinato.dts:83: [child-name-order] child node 'CHARGER' out of name order
  samsung/exynos3250-rinato.dts:103: [child-name-order] child node 'charger' out of name order

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-rinato.dts | 160 ++++++++++++------------
 1 file changed, 80 insertions(+), 80 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
index 8b28857aa182..bc5926bd9be7 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
@@ -31,11 +31,6 @@ chosen {
 		stdout-path = &serial_1;
 	};
 
-	memory@40000000 {
-		device_type = "memory";
-		reg = <0x40000000 0x1ff00000>;
-	};
-
 	firmware@205f000 {
 		compatible = "samsung,secure-firmware";
 		reg = <0x0205f000 0x1000>;
@@ -53,9 +48,11 @@ power-key {
 		};
 	};
 
-	wlan_pwrseq: mshc1-pwrseq {
-		compatible = "mmc-pwrseq-simple";
-		reset-gpios = <&gpe0 4 GPIO_ACTIVE_LOW>;
+	haptics {
+		compatible = "regulator-haptic";
+		haptic-supply = <&motor_reg>;
+		min-microvolt = <1100000>;
+		max-microvolt = <2700000>;
 	};
 
 	i2c_max77836: i2c-8 {
@@ -72,6 +69,15 @@ max77836: pmic@25 {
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
@@ -79,10 +85,6 @@ extcon {
 			regulators {
 				compatible = "maxim,max77836-regulator";
 
-				safeout_reg: SAFEOUT {
-					regulator-name = "SAFEOUT";
-				};
-
 				charger_reg: CHARGER {
 					regulator-name = "CHARGER";
 					regulator-min-microamp = <45000>;
@@ -101,24 +103,22 @@ LDO2 {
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
+	};
+
+	wlan_pwrseq: mshc1-pwrseq {
+		compatible = "mmc-pwrseq-simple";
+		reset-gpios = <&gpe0 4 GPIO_ACTIVE_LOW>;
 	};
 
 	thermal-zones {
@@ -300,6 +300,61 @@ s2mps14_osc: clocks {
 		};
 
 		regulators {
+			buck1_reg: BUCK1 {
+				regulator-name = "VAP_MIF_1.0V";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <900000>;
+				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			buck2_reg: BUCK2 {
+				regulator-name = "VAP_ARM_1.0V";
+				regulator-min-microvolt = <850000>;
+				regulator-max-microvolt = <1150000>;
+				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			buck3_reg: BUCK3 {
+				regulator-name = "VAP_INT3D_1.0V";
+				regulator-min-microvolt = <850000>;
+				regulator-max-microvolt = <1000000>;
+				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			buck4_reg: BUCK4 {
+				regulator-name = "VCC_SUB_1.95V";
+				regulator-min-microvolt = <1950000>;
+				regulator-max-microvolt = <1950000>;
+				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-on-in-suspend;
+				};
+			};
+
+			buck5_reg: BUCK5 {
+				regulator-name = "VCC_SUB_1.35V";
+				regulator-min-microvolt = <1350000>;
+				regulator-max-microvolt = <1350000>;
+				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-on-in-suspend;
+				};
+			};
+
 			ldo1_reg: LDO1 {
 				regulator-name = "VAP_ALIVE_1.0V";
 				regulator-min-microvolt = <1000000>;
@@ -549,61 +604,6 @@ regulator-state-mem {
 					regulator-off-in-suspend;
 				};
 			};
-
-			buck1_reg: BUCK1 {
-				regulator-name = "VAP_MIF_1.0V";
-				regulator-min-microvolt = <800000>;
-				regulator-max-microvolt = <900000>;
-				regulator-always-on;
-
-				regulator-state-mem {
-					regulator-off-in-suspend;
-				};
-			};
-
-			buck2_reg: BUCK2 {
-				regulator-name = "VAP_ARM_1.0V";
-				regulator-min-microvolt = <850000>;
-				regulator-max-microvolt = <1150000>;
-				regulator-always-on;
-
-				regulator-state-mem {
-					regulator-off-in-suspend;
-				};
-			};
-
-			buck3_reg: BUCK3 {
-				regulator-name = "VAP_INT3D_1.0V";
-				regulator-min-microvolt = <850000>;
-				regulator-max-microvolt = <1000000>;
-				regulator-always-on;
-
-				regulator-state-mem {
-					regulator-off-in-suspend;
-				};
-			};
-
-			buck4_reg: BUCK4 {
-				regulator-name = "VCC_SUB_1.95V";
-				regulator-min-microvolt = <1950000>;
-				regulator-max-microvolt = <1950000>;
-				regulator-always-on;
-
-				regulator-state-mem {
-					regulator-on-in-suspend;
-				};
-			};
-
-			buck5_reg: BUCK5 {
-				regulator-name = "VCC_SUB_1.35V";
-				regulator-min-microvolt = <1350000>;
-				regulator-max-microvolt = <1350000>;
-				regulator-always-on;
-
-				regulator-state-mem {
-					regulator-on-in-suspend;
-				};
-			};
 		};
 	};
 };

-- 
2.43.0

