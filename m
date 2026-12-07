Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632688;
	b=saUDWLtlyW4Q/cvwZ6HiO5aDMRJ2XvnofRiDUfM/Zjm2JQsZ3fFxoTYqkEpod/IJnR9Y
	 y0bkKA1xjdTGDeRJtAdLgSQm4XddjBJbVnxMaQhsLXB1M9+WUDvvcxVHzutU+9sqz+rZo
	 CdrW2yq0gdHTe/KBMymwKizNCTkEsRyjhbyszeUdcB8suOpkerPQ3AKZfwH/9tFoj2Mhl
	 884GPbS+7sIrpmq/uDXsJ7J43Qn8PoLMgJx9w+xslEF3SIsm0Lcapg+gXVz/bASjMCtIw
	 hw63ODK43BY28yJimXa7yAQlokAKCjD/UE/Zsic4CNF5i8r5wFSaDoT4NMJFFKrMV4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632688;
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
	bh=uE/ueD8Fc6TjeQv+ag7wOR9kncHVfqX0gGeoDwDjX00=;
	b=pBfQN7N6mn/tZWg6a/vDe7xuw1pe/d/EUy7SJZxyXXGMkvVt9chQyYkqTV+EIimv4bsI
	 K8v5O+dIRVZqMQeNQ3V5BoIB/J8+uHeXZ9iDaTjTNE0GTCjBCsQIuFoKUimb+Sy4p50a1
	 3UYrHO3mM9XW1tgp8VssVHzSve6nNqPSPPI8spx/NxUuNHC2RPuxVRAFJWDqB+9CzkX6R
	 6t4HsE4VpQIXyJgquOgw0ecKMzEJT1LmAqER0YQNvITSFc1NK0bNp0RrGWf0DJjpwX2Xd
	 Jtcu2LVkOohEbfsWcz1i6u2nY1etQikHIL0uH+hIgmzRO/LZ33D8+gICOnPwR4gAIvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=oLif0Vmf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.59
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013059.outbound.protection.outlook.com [52.101.72.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D8B606A680;
	Mon,  7 Dec 2026 08:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D8B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=oLif0Vmf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mCC38+SvluDv/SWgsbQlfxJhif+Y5RDv+h9cjwFknXy+IaDpO6OjldAT0/+8CdwWKZMMSIChMx+aiCmGsN4UKhxcf86udFy+pYRWQbD7mGvaX7OxJ3lWmcdR8khewy5qcYaa2v2XCjKtsLABArtqoqOGM1Bc+LNzPu31VdIYz8SBqgYbMod+LOP1xMdJqMtUJ0P9Xp4kj+/Ezc4LUfAd2KErm/70AjX0smgxuepe6gfuiOY45UCb1kO6F4p5vpAEYxl5SgM/t/T+H4F4pzJrHeL6fjAKTtYrEbnTDIvxChVvKh4CzLMdKzFrMKk/xE+Com64iMX9oRS1HRnJYcH3Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uE/ueD8Fc6TjeQv+ag7wOR9kncHVfqX0gGeoDwDjX00=;
 b=Pxhi4443sy03CSS63c1xYDvgymEa/fs95t+JDg8l/rTUoGukGvc1ZdA+xugVhAEv+Sd5mKIJfFJLyraA2DSbMXgvUC5BfqjfeN2IxnsFj7l4cRxZUco2w5zCRJv6kIEp/2H7UAjiqvJLJVLODSLgf4Nl4S6AaW82bqYiayKOK6QIku0Zw7amp9wJXSwmiiPZYNOcfFQfaFU/8GHMu7/uRad9RXtDxpM6svqn3KASoCtMIvFnhnJTN9O4cmjuAG+Pd4VgggHc+1GkAeX6eDUPQUyR99cuc1CJ4DM9fkbr/J6CxtVY/G3zwAa29V4mCY1JA5iAIXlNkeRbDX2LanRFxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uE/ueD8Fc6TjeQv+ag7wOR9kncHVfqX0gGeoDwDjX00=;
 b=oLif0VmfYPaiYF4DHVYpK8WmF+9laNuP4n0vI/cngDZ9wm+bJ9QTcFqb6D+pKo1swtv+f7IX2KALCQ06CQhjIAN/MK1uBsNdUcBoWsbfZde9DdIjpYE9Z1rUMlo3nD5d8UnJzq5JumRTznMrwDION9cbTK8RG280WIfckYZ8/BU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by AS4PR02MB8670.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 08:38:04 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:04 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:22 +0100
Subject: [PATCH 09/22] ARM: dts: samsung: exynos3250-rinato: sort all
 properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-9-d703c6e16ec3@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3396; i=henrik@grimler.se;
 h=from:subject:message-id; bh=tFGMVT9UqVTcZwlpNjtXrqJiIQFCqBGK5deGcbiZIbA=;
 b=owGbwMvMwMW4gT3Pk7swMZvxtFoSQ7ZYgXYRT2/mwjK+ZRMYf2l/NGTWFX2XlbRTu9CYZeGkE
 pGLMUqdjMYsDIxcDLJiiiw69ZrrpnfKp0iufHQWZhArE8gUBi5OAZiI1UsOhobzItdFPL9v5ej4
 HFQ1N9zoatelkhSDGSVn8k6eec46KU5UMz47et3pjXYKq2KKjkeUWhSmn7PWP6Dd6FOxxbTkTvW
 x/8dezf/GmL80x7zQYae4Z4+nkS5r7DebjZs7xaKlHEuKpRmyTnEcUjq56vi3lFktNmu27Py3T/
 eIKD9Pb0Ov0z6bvsyzP6WXHszqfPvoCLOaakrTO6kVimHGchcvXZTof39Mm5NTWcV6tcOLT1blx
 5g4Vy3Of7HrC+Ndm6MLA5i74itUnzwSOdJrzNz/bz5vmeKFqU9P/sm2LqsL5/cy2FL/9kTbilk1
 q3h+tG5+HbIn577Qqk37LscsmHmraiZv05IHJjrsws5VAA==
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GVX0EPF000982F2.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::1ab) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|AS4PR02MB8670:EE_
X-MS-PublicTrafficType: Email
client-request-id: a6f7d286-af69-43e3-aaae-a2978d0a6004
request-id: 34630966-e2a4-4979-d78c-08df543d6937
X-MS-Office365-Filtering-Correlation-Id: 34630966-e2a4-4979-d78c-08df543d6937
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|10067099003|56012099006|261021135927099003|261021123027099003|261021121427099003|261009223027099003|261026121527099003|261102123227099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Nvgr7srjSMns3XO/7TxjJvN2l8Djhd5zS4uDhG3Wy++bUveIXxN3NMH6oR0ELDPDtnL4gcaJTrpYTe9se1nvAlaBi8GQD66NklMTwKod1W6QcQ2dkO6NGJ8cpE3ObKqYQu4kH5mVrIOjVdCJj9O1N1QZ0pCbVTeSRgJg3WG0inJXSPz1zb9VC7xmcqSKV7eFUsuqgoF+B8fjUGEBtFsNCqOdWdSNwWse54HjkiC/WgsfleF02D1AA/cbUEVoMIneA/E7UmAn++DGdQSzcrr4X0diGlaCwL8t+4NsO9x5z6KOWimYrksWPCR8UgXLStrmODSMtCtwhEzeuzxmTbxjtxK7O1Mn6gd2QLxb/+2Wwxhjf+bWXP3Wu0EQY4Cpwpr+39htUFnDMVlhuyMxszsc/2xOwacuoq7MOk1e7jZZ7BxKRE4TSGjhd94NHK2jJUb9apARKRA59+h/Dvr9amgVX4VWi0VflHBIQ3OLkqjsvRCaUL1vsaB5U+H2PL/SDRvQzDeJa9YQ92JuGyQMHWrevXX0kHcK/DKHKF7+2m4LmxebPLYdwjHDYgaz3Ym34g2ILhNhWQ1zk4Yx4T3vKhYhPnendpZw6otRbYhpiSwoSQLvasbuveuIr/ThdjjnTe2xwKyMxCACirvp/LB+8k6oDTVpa655H8a8BVKfWFs3RaM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(10067099003)(56012099006)(261021135927099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M05xaXBmMWhVY1hyQVVNbzI1SlBhNXI4cUI4WTExUklvUzE0YktMZGZHV0NK?=
 =?utf-8?B?ZkJrMXBXdUNWem9DSjNoY3R1aDZRU2F3cHQyaG1OVm52dGlzL0l1WGFwQ1Fx?=
 =?utf-8?B?SXNqRGRGMSsraU1RRURhMnJxV0NEVkFMUGU2SzVzYWNtZUdoTUZ4bWZOSEI2?=
 =?utf-8?B?bmlPUWVXTk9ONWY3eUtWRU9sWThHdnlTNkErTGFqSG5mTmhCdnZzcWNkUGxo?=
 =?utf-8?B?VHdTRm95cGtMN3ZwbEh0TWZVMEVoMWpmYUZodXowNERsNmpzVGZXNm1OQUk4?=
 =?utf-8?B?cFR5dDcvWVZBbUlhc1MydkZUQTkvUWZ4OWcvWk9pa0E5dnMzODJOcy8wL1lh?=
 =?utf-8?B?UWRSU3RLNDJ4d3pzbzhHTERsaUZNdk5KckZTcjVVeTlhRDNLUE5xUWJBdE1V?=
 =?utf-8?B?dFI3emlPR2p2SGRVRDd3R05ZYnlIVjBUcDRXK3RQR2x3R3JFeElEQTVzOC9n?=
 =?utf-8?B?ZVhlcWlPcG82cHpNNWVtdllMNU9zQzNEQ1R2SHEvbnMxcVVRc1dLbHppdDZz?=
 =?utf-8?B?OE9xSndkdkgwOWYwYzBlR0wxQ1NZZjlaM2k3OUVUWW8wZ0piNEVGYVlnWUdt?=
 =?utf-8?B?UldGa0xrY2RBVmJWWU1DbHpFSnQyemN1d1NXOEZqaTBXV3JJdHZ0Y2RNSktx?=
 =?utf-8?B?ZUh4VnAvMFNuNEFrdmJyTFRpcVArTTgrTThHSmFzWTRUSnVESitFeDB5T2pV?=
 =?utf-8?B?UWpRdXYvVUJ2SGpYZUV3QnpRcGZIYytyaytqcGJ5VkFwQy9iRFJuWG9uVjkz?=
 =?utf-8?B?OFpuQW1VUUladURTRVVDa3BRaG0vcE9QUzl4WGNwWHloMXE0YXg0NENQbFJj?=
 =?utf-8?B?dmxZNzV4cVdNYkJuaTlMV1hvRHFwQlNWYzBabjAzN1Arc0ZyRkVWdlM0cFFD?=
 =?utf-8?B?djFHWU1VZ1c4aTN4MStScGRXbDlaWlBGUWIvY3I4cVBzUmZjanhPaTNDTjVm?=
 =?utf-8?B?OUpUNlVUczlOSE5NQm40NHR2UnFULzBacjlLWkVvWmxNTXJhbUtmZSsyRHNW?=
 =?utf-8?B?S2JKcGVNRDRFUDhleVpxQTdaaGMrRE5mWi80U0ZOemlmbDlBVUFKc2VKVnI5?=
 =?utf-8?B?UllhWEtwb3NxZWF3OUVyNXNYZy9SSS81aE55WmdyeE9TQ0puVEpycC9tSkNP?=
 =?utf-8?B?UWk2UmIwMFcyeU4wU2dxaElZaVJTdnlyWlF5OXhtcFV5aWxsak9GMDBob1hG?=
 =?utf-8?B?NFM4MU5Vd2MySythWXNoMkFDa2VTU0p3RUVBa2J1Uk15WDNCeEJSZHNORWNY?=
 =?utf-8?B?SHRITC93RjhjdlhBdEpLTG14N1lJTE12ckNoRUM3ekp6NlNXL0IvaXN5VE1W?=
 =?utf-8?B?cHRRM0NjNi9pb1hicGRkU1pLSGVJbS9VK3BtaW1wRWt0MEFyQWFJeUVxNDUx?=
 =?utf-8?B?eTFGdkNFS3hkRHh1MzZvOGlTVnpJcWNCMmJOL1lRS1g2dE1oTEFlNmZZOWxM?=
 =?utf-8?B?UGdNb2RPaldjcHZCaXB4QmhwVG5RNWhndEdPVkhNazQvTisvT3RHMFVpaFJL?=
 =?utf-8?B?YktmSkZEWW5mR1ZMaHRNdDA0bTFDS054bkxiOGxialg4bU9md21kV082VVhP?=
 =?utf-8?B?RkpMbFNTVGgwdnIrbjFRdnZ0d2s3Z3BLM1k3c1RqbFA5ZDczcVYxZnlBTTdB?=
 =?utf-8?B?anR3Yi9hdGp2SWpoMlk1d0FFaDBlenowamtiOXQydURabTRuRk5NZlcyck11?=
 =?utf-8?B?NkF2NGJGNkp5NUxOL2tKajA4R3BZV2RHeXRkRHBPOUZmSDVWOU5Ra1F5VmU3?=
 =?utf-8?B?ZzZ1Qlo5NnJVQkVUeHU2RGNZNGttb2pGYm5oSlcxcGhPYjRaOHFVbmJrMklm?=
 =?utf-8?B?YmxSd1ViTWR3R0pOWjRocnovNGwwaDdlZGQreFlRTytTR1pjVUhuZzE0bCtY?=
 =?utf-8?B?SFI3TldPUXU2UUpwQXBuV1RYZzVTQU1BYTdSd3N2NXdGWHI5b0llUHRwQnRR?=
 =?utf-8?B?bmRiUzloOE5PVjl3SU4wbTVIS0dtZlc1Y1UyNGtzOHBsUU9jN2ZvTDZhT2NX?=
 =?utf-8?B?ci9zSDJDaElTby9hR0l0OUFCNFdMcHIybEpqYVVSUHFXL2RzakFxVGx0dkVR?=
 =?utf-8?B?KzY4R2F2TDdnRytreDhyYmhSTGltcDZxaWs2RDdsdDZzZFhtQ1JYQ3JuRlN0?=
 =?utf-8?B?Q3pHTG1QdG1GY1ZzYURIdHpIeGNHOG9rRFZoUDZhVnI2QncvenBHMDc1RHFv?=
 =?utf-8?B?a01DQzcyUlk0NS85YTFjUDBhOHdNdTcvUzJuNEVtS2o1azNqMSt6VGFzVFJ2?=
 =?utf-8?B?VU5jc2J1ZGNyckJTWlU5RWRGZkQ2djBDa1hmZnBRSzFKNXQrYldrN1RHYWlp?=
 =?utf-8?B?cUVURWNoQ1FldVUzeWpxdVBWZUJGbVd0bHNCUC9kaGpicTRDNk9nUT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34630966-e2a4-4979-d78c-08df543d6937
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:04.7046
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xLDvBBKo8C8jzULwwuWAhlu7F/pAlUIGH6Df8f6VW1E+lov5S4JgwiE9d/H6CnPIqzLgb3w1AiuOh+vy1e6AFA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR02MB8670

compatible and reg should be places first, the vendor prefixed
properties be placed last before status, and the other properties be
sorted alphabetically. Fix it up, to make the nodes easier to follow,
and to fix warnings from dt-check-style in strict mode like:

  samsung/exynos3250-rinato.dts:50: [property-order] property 'label' out of canonical order (should sort before 'linux,code')
  samsung/exynos3250-rinato.dts:72: [property-order] property 'reg' out of canonical order (should sort before 'interrupts')

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-rinato.dts | 26 ++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
index a4983961f6ad..38740e771b1d 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
@@ -46,10 +46,10 @@ gpio-keys {
 
 		power-key {
 			gpios = <&gpx2 7 GPIO_ACTIVE_LOW>;
-			linux,code = <KEY_POWER>;
 			label = "power key";
 			debounce-interval = <10>;
 			wakeup-source;
+			linux,code = <KEY_POWER>;
 		};
 	};
 
@@ -67,9 +67,9 @@ i2c_max77836: i2c-8 {
 
 		max77836: pmic@25 {
 			compatible = "maxim,max77836";
+			reg = <0x25>;
 			interrupt-parent = <&gpx1>;
 			interrupts = <5 IRQ_TYPE_NONE>;
-			reg = <0x25>;
 			wakeup-source;
 
 			extcon {
@@ -287,9 +287,9 @@ &i2c_0 {
 
 	pmic@66 {
 		compatible = "samsung,s2mps14-pmic";
+		reg = <0x66>;
 		interrupt-parent = <&gpx0>;
 		interrupts = <7 IRQ_TYPE_LEVEL_LOW>;
-		reg = <0x66>;
 		wakeup-source;
 
 		s2mps14_osc: clocks {
@@ -617,9 +617,9 @@ &i2c_1 {
 
 	fuelgauge@36 {
 		compatible = "maxim,max77836-battery";
+		reg = <0x36>;
 		interrupt-parent = <&gpx1>;
 		interrupts = <2 IRQ_TYPE_LEVEL_LOW>;
-		reg = <0x36>;
 	};
 };
 
@@ -641,12 +641,12 @@ &mshc_0 {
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
@@ -658,14 +658,14 @@ &mshc_1 {
 	cap-sd-highspeed;
 	cap-sdio-irq;
 	keep-power-in-suspend;
+	pinctrl-0 = <&sd1_clk &sd1_cmd &sd1_bus1 &sd1_bus4>;
+	pinctrl-names = "default";
+	bus-width = <4>;
+	mmc-pwrseq = <&wlan_pwrseq>;
 	samsung,dw-mshc-ciu-div = <1>;
 	samsung,dw-mshc-sdr-timing = <0 1>;
 	samsung,dw-mshc-ddr-timing = <1 2>;
-	pinctrl-names = "default";
-	pinctrl-0 = <&sd1_clk &sd1_cmd &sd1_bus1 &sd1_bus4>;
-	bus-width = <4>;
 
-	mmc-pwrseq = <&wlan_pwrseq>;
 	status = "okay";
 
 	brcmf: wifi@1 {
@@ -716,8 +716,8 @@ &xusbxti {
 };
 
 &pinctrl_0 {
-	pinctrl-names = "default";
 	pinctrl-0 = <&initial0 &sleep0>;
+	pinctrl-names = "default";
 
 	initial0: initial-state {
 		PIN_IN(gpa1-4, DOWN, LV1);
@@ -784,8 +784,8 @@ sleep0: sleep-state {
 };
 
 &pinctrl_1 {
-	pinctrl-names = "default";
 	pinctrl-0 = <&initial1 &sleep1>;
+	pinctrl-names = "default";
 
 	initial1: initial-state {
 		PIN_IN(gpe0-6, DOWN, LV1);

-- 
2.43.0

