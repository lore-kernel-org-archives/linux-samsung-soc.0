Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632682;
	b=mN5ppAwrlWpIepSvyZ5+27HXsE4PqDRoSR5DAy+2oV3Bgv5yiom0bf+wmlPKkpRS0wnX
	 p2lLRfun3RnFUeyU3rxpcDJkDr9QZj13u462kVG7GCIyp7qeyGBzjirkPnyXkEl4tmaLz
	 +SgHYM38hwmg1j0cpSfz9oyVR8VhKvtLEaLxhzXQ9xjHPFNQUi9YzWi9tCfuv5wBOu6+F
	 cvPgwIH4MTGk0h1b98w6TffcK7ofDkJSNePWLMvGFsKS25niW8u+fnhikaNubQ7y7aJw5
	 SD155AUliyYZgftv8XfEgqG5hGcL7X4NuW1F+WQnLxCoWfL18kcKFLjQgj6yTlxoI3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632682;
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
	bh=HhTCjWH4txP8i1XnSK2S92c2PB3mYm3uxWHfgHgzEuc=;
	b=XjNd7F5qQn5LzpFJwrgtwtQqO9XjDwRbi98OcgD2oAlp2T3O8A2VKs4HzNP1e9G+G5wp
	 vU+9tsL57w9pK/84m0IeGN6ogaEhHVtnfSlGFQwbxHa7KlKvJDOZGQwecIEceGmDhvUOt
	 DEIKbdGqk7ePHNeyRA63Gg3QV63bXoA/hgDk0+G9SjRdUnVcoRRzWcSk06VdaFh3Kzqo5
	 gdR1fXPHtjNjVxfZY6MvZslCbFHehrOTtwgvwfeuLLOEyg4kOVoxPLNkgoUBFu+tOlNZZ
	 18wzIzXoVViY7TKt8n1ymq8H23M1usNhjWuzyBdq/4asyh61mpg9Vsf7jsIz3HocRYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=dWQmdkA8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.19
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011019.outbound.protection.outlook.com [40.107.130.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82574606A688;
	Mon,  7 Dec 2026 08:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82574606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=dWQmdkA8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QByAO9ez6crKuncMzfKlAYpj8nni6lePfmzccAY0IYWbJAlSgP1pW28l1kKyf45+eb9KY2h/CEm/W9X8t/d5oV9KXJqJU2Kd4HgJFgH7b4QjqnTD/cTUX9pe3DkMRUS5kQphGBOkFiVhUVV1K81aZvbgU2XzXI5RZStnYt+1opUHDLI4JlOJpY1fE9AP6JIDv87T1meurTI1GZYZ3LRdYkYp+cpFa7qZ9V1uwSVM24kZkMfW/TWNEpy+hO5rxgCxaSiO/gUYR/HFYobvaLB6/8YpKJTl68YcagbkOx159Dnue+rggJ/1c0FX3S8JgyJ4xpdlYqnf82AQsChznX2ZJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HhTCjWH4txP8i1XnSK2S92c2PB3mYm3uxWHfgHgzEuc=;
 b=H1rt1mvSeud0pR3qvDzlIYFPtlJCiX/g+60wJcSYVUsjfvTzA/wNLfi8KDCOwMCf53k4MvgdcvwSC/f1LQu41MP4p8MyR59AqcXS8aVUoOu6XOSCpbSAIMm2fbsQe+fpItOqaAX3FosWv0Asdq57+lbxTot2hKnnChL0jua2fsejqcQIPn6WaBFMmhtp1qhooWFSWtQ8OfrH2pNNLjAmu/1D3g/RApdQO4SisD5oS8LyzCSuZiTQKLodlQklrTZD+nPhndbEwLOmXe9KzgBIJH+n6rnHhyQDFnkKZpa42PAuXx4ez5Savv+ZH05G0N/VokRLQKQVOwD3z/Majn+1BQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HhTCjWH4txP8i1XnSK2S92c2PB3mYm3uxWHfgHgzEuc=;
 b=dWQmdkA8V3DY0L3kIbmzStXNAdUDZkHuqlZrFXCXhPVGWTVuO2rMd80mYl3CJ6B+HDf91XOFLQpuUzVH+gHm8QOQWbBS1OjxHCT1RO+gXWGNmCDJLQzjBQPrSKJrdMy/4pRNps0/TpZHIR/CNbgzcyYRjLA4dt3D4qtCr3tQQ8A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DBAPR02MB5990.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 08:37:58 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:37:57 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:18 +0100
Subject: [PATCH 05/22] ARM: dts: samsung: exynos3250: sort all nodes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-5-d703c6e16ec3@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8940; i=henrik@grimler.se;
 h=from:subject:message-id; bh=lnA0KU/8FqXTc2oT+4lB1WhfUgli+/bQ78rv3kmC0hY=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnAf94RhnLwY0PfaOcfRy8IX/cS8UP4xCSqT3
 lz7giex3JuJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwHwAKCRCwB25JC3Fh
 a10WB/4ikgWInC8QWC/bwwkMaXgALhbUVUN1Oxa7tHGJx54wfoN6P8K3zy4fK2bEVr7FNtiEvRU
 xjDIAHBfnFIaUAjzTq6cbOASEBBJzbMz/gaoNlwcPyedhsWI3S+WIaZnRAo5YLw5fEgMurcGYZf
 mt0sw0n9sCgtjlH9Y39hWoggGiujoRZFm4PW5CS2YQRMjtokBbPWfgffo+jiUSoMbT0tEg/YYlP
 v91oKkX4pUI6/o5CZG4o07kfmQM7xYn0jQQyD2VVmUSQmJKg/IJKNu1h9cdfSb+Wyj9TyQlvNZg
 Dw7rSPGJON+4R5AsOoyMAPmZJZTPnMZdfFp15GKta13lyhho
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GV2PEPF00023951.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::35a) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DBAPR02MB5990:EE_
X-MS-PublicTrafficType: Email
client-request-id: d239ad1f-1309-4af9-9f88-071217ee533b
request-id: 4f4d3931-cfca-4357-ae75-08df543d650c
X-MS-Office365-Filtering-Correlation-Id: 4f4d3931-cfca-4357-ae75-08df543d650c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|10067099003|56012099006|261021123027099003|261021121427099003|261009223027099003|261026121527099003|261102123227099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	1sItNLLgEEo2O1h0+rGZxfpA+OPbGVfrE6l3XwpjfL5Pr/GpVxpj8XDk1y73RBVsBnpqh2mEggSQjthBvlqab4h6VZsDYYixhUOWQJrdJhpUc23W4bLsHzxVk3drnS8eMsMokMU/EQUBs0vD/kPUr+LgzPaIdUbTNeNYyE0lfC533Bg6GY9zZUJqFX5BOHOgo/cx07ZkfXDriWSWpyZqSBlKAEOpCnGc/Tp5U6dcUzcmSuSd/+8K+hYF8UtdGs7q5HBR9ifhaECy/Bq9XSOMyJ1h4leu0jman47MfvQS8JnYg1P/UqkxM4vNEs7bmIyyaoPeNNbZLXR9GYZ7Uh5u3NIKiCPt9/XdffEp/NZ2PiINCARRfHECKc7zdVu/C9ChhHvre8wHaQvY1YSHSjHUKs7NAyj/Jfpy8cJWVn1wCr+7UJaJhZ3H8y7OpCm0NIGpeTYgNhCohhFJ9D3WmslPDJJDo0n7LTsOYvSNXDylGotIP/tlbN44L5+jtzQeuPSQQdCranEVBahvLy0lhshfuM/XmBYjsdMHT9LXiSrmm2L4NuAl9ajs3aamSSzwnPRB98Af/0XZcrSKihWsDViQUVT16+6+VoDZn9hVb1/yMB7AuTYoqoUYzOR5/GKo+WReERm2sFinod7GuIolfmfF+s3NqkkcUyoe563pTXcCag8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VlJ2OXRrK3JKYnNBTnVEK2hGWGNGQ3h2NnlnR3pScjEvNWZ3SmZtQVRuRTZL?=
 =?utf-8?B?VDN2aEJLTmJFVkF5ZEd3YkZiU1VXT0Q3SlNQcGw0ckVpZlBGcExkdEljNEVi?=
 =?utf-8?B?cVZYM3p5Y2VXbGFZcGtlWmpLdUF1dEZyMlZ6dXVxdXF2Qkloc1VnUHFZdlZs?=
 =?utf-8?B?ZFl6M1dzbVIwWnp6dk5aOTF4cXBEcE13N3AweDU1MXRoa3ZrS3FBcmFPaDFs?=
 =?utf-8?B?OUtMcTc2b0JnMmp1OFZvcFlEdW9mOHpLclZTMjRPVjZJb2xubDhpL1ZqeHkx?=
 =?utf-8?B?cWhpR0UzY3FjN3duempkSnF0UkFWYlk2Y0V1ODFqNnI2OTkwZ1owVVNSemZS?=
 =?utf-8?B?ZHBucmVaM3htOTlzeXh2Y0VMV3J1Q3ljL2lIcHFNWXJvYmhocXUzMXZYZTE3?=
 =?utf-8?B?RDdOVEhsU2NlVWRjWDNjTXpUQWk2eXdOY2JSQlhrdkgyQS85cFc5Smx3eTBZ?=
 =?utf-8?B?RGtzeDV5bmxMYWNQN01YSHZqQldoV1Jld2hEZFZRaFF1NzkxZE0rUG1Lc2VB?=
 =?utf-8?B?Y05yeXNFQmV4VXNrVmtQd0h5c1ArL0VSL3pva3dYczMxM2VSSFFJOHNwKys1?=
 =?utf-8?B?NmNxd1FKWmF1THJxdzVJRE5rSElyYUprWmIvd3BsZWlwajhlaVU2OGxFMXdx?=
 =?utf-8?B?emU0SENKRE9SNjdhWWhhYXZ6QnhyTFM0Y09qUE5LYXhiVkkvK1VuNk1sbzll?=
 =?utf-8?B?NTcvalg0Um1ITUJxSnRTaFFZbDBOV2ZEYm1MQ2o4REJDZG1mV0FMM0RqUlYx?=
 =?utf-8?B?NjV3OHNPN0NuNlF5NHhwZWM0N1RkVHk3MFNlL05meHhPUkM4ZjJvUXJZMzdr?=
 =?utf-8?B?eGlLQ0NHOERLQmRRSHJGdTJtUkF0cEpJQmtYUHViS2JFWHlHeUJwWmlQQXdM?=
 =?utf-8?B?bVRFbU1IbCs4ZFhOZ2lIOU1NSS9YcVN1M0lvcXdIOS9rY2p3VE9GeFFGUnR3?=
 =?utf-8?B?L3BWdkFUclRiSm8xS2trVEFobFhZRlhSWG0vTndCNk5TdVU2UXNYQ1VqWGY1?=
 =?utf-8?B?L0c2aGt3am5qazV1d3ZOc1RoRFRoWUk4RmZ1Z3E3V21nREljcWNBRTM0dEdh?=
 =?utf-8?B?S3grL0V1eDFaeWN0eDFBS3dkUkdlNmVxWHJ5bWxyRlJKVjVJNUZhcGltT2xG?=
 =?utf-8?B?a1BGZHdWU3MxaDBFMGR4T0h6S3BzR21SM1FBMUt3YXRybGRIdThHSEoxMUFS?=
 =?utf-8?B?WmRaeGc2aU5rM3R4ZFNPcjBmM255OTR6aFVQVzgrYXBTUTc5azRnV3JEM1VG?=
 =?utf-8?B?bllGK0NickNFNzRpNGZSQTBabDVTdU5MemdnTDJJVnVzSFloR1lIMXNweDZF?=
 =?utf-8?B?dzkwcFJtMXJkRWhEaG5lSEN5czhpZCtZTUxKNVN6RlVRVjZTY3EvTTdXMkhp?=
 =?utf-8?B?d211ME8ycndRbGduWkM3WXhEa0JLYTBFVzBtSjFIOEYvL2hrc3gyRGwwWVhX?=
 =?utf-8?B?ZjRTZEJYa09UN3RhT3BCcmdTYTVIclVMQ2lGaVlDTkRWZ2JLY2ZQdGs5RkRI?=
 =?utf-8?B?bHZ0TmFMdDBxSDVUYmR2cFN6ZXkzVWltcFlEVmlJOGxRc3BER090Rk5JV2ZO?=
 =?utf-8?B?TXA3Snk0dlNEMm9vendxVis0MkJDY2Y4SVo3MTM0cy9oNWVFQ01tQVdCMXV1?=
 =?utf-8?B?WjgraGUxQU04Z2p0bWdnV0hRdW12TWQzakx5NmpsWno1L2dRajJvOW04RzZq?=
 =?utf-8?B?QzZleDF6T05IK0VCN2RQNGllNDFSYUJIOTc0amV0SDhIOThlWGZVenhnU0VE?=
 =?utf-8?B?WWpDWWdzM2NSR21tSnNka0d4S3RpZGdibUFPbStyWlVqbmVzZmE4eURyTDVD?=
 =?utf-8?B?Uzc5dmRzK1dEVHpBZU9lTVlNSG5TSVZtQitKdjhhY3ZTcGdTZTB1WTBxVjRH?=
 =?utf-8?B?YWxIZ0NkYkhKNWt5b2R4OFdqeEpNWEhhcFV5c1lTWFptZmt2bndmUDVsUnlw?=
 =?utf-8?B?V3RpUExqQ3NaK2dJRXdObmZadVpzZU5hSEh5M0tJb09qQVJ3RWFZSVRVOTd0?=
 =?utf-8?B?UGlZWkRLRHc3Z3k4T1JuUHRNMjl6bmdleEE1YVZZY1pjUFEwVzBEcTRFczh3?=
 =?utf-8?B?YTA0bVdaQVhmTndtT3pRQ0lFd3J5ZlJvZXZDRWZlcGpIL1NrbXVFczFBZ2xC?=
 =?utf-8?B?dStKZVpvUDQzalk5WFZ3a1dtZjZzenVSdUUzMkFSVy9ydHNuVTlKbU5GQ3Vj?=
 =?utf-8?B?M3VwYllCM1c5aTlQdUhxSy91VmgzR0ZJdHlkZTZyeHV5d2V4WFFmYndjenJY?=
 =?utf-8?B?dXIwOVNIZ1ZnUTZrMjVEVmhCNkxaR2JnQ0ZqcUVneSsxVXVJNDdBd2lsSzNP?=
 =?utf-8?B?ZlhmMWtNZExkdEExdFZrRnpaYkp0VDFiSVpGc3J2cWlYNVNWdXNSQT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f4d3931-cfca-4357-ae75-08df543d650c
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:37:57.7989
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vTeTZhOTlXMYmU2G0I4RvyLiNuITENuZ1tyiQUjJfU8GcMSODYtYyZL8Tk/huhmwCNSXFzcxqR3PrSMPH/g4Lg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR02MB5990

Move around nodes so that they are sorted by reg address or
alphabetically. Fixes warnings from dt-check-style in strict mode
like:

  samsung/exynos3250.dtsi:261: [child-name-order] child node 'clock-0' out of name order
  samsung/exynos3250.dtsi:472: [child-address-order] child node @10070000 out of address order

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250.dtsi | 246 +++++++++++++++---------------
 1 file changed, 123 insertions(+), 123 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250.dtsi b/arch/arm/boot/dts/samsung/exynos3250.dtsi
index d7398cf2facf..6fbbe8674b9e 100644
--- a/arch/arm/boot/dts/samsung/exynos3250.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250.dtsi
@@ -217,6 +217,27 @@ bus_rightbus: bus-rightbus {
 		status = "disabled";
 	};
 
+	xusbxti: clock-0 {
+		compatible = "fixed-clock";
+		clock-frequency = <0>;
+		#clock-cells = <0>;
+		clock-output-names = "xusbxti";
+	};
+
+	xxti: clock-1 {
+		compatible = "fixed-clock";
+		clock-frequency = <0>;
+		#clock-cells = <0>;
+		clock-output-names = "xxti";
+	};
+
+	xtcxo: clock-2 {
+		compatible = "fixed-clock";
+		clock-frequency = <0>;
+		#clock-cells = <0>;
+		clock-output-names = "xtcxo";
+	};
+
 	cpus {
 		#address-cells = <1>;
 		#size-cells = <0>;
@@ -258,27 +279,6 @@ cpu1: cpu@1 {
 		};
 	};
 
-	xusbxti: clock-0 {
-		compatible = "fixed-clock";
-		clock-frequency = <0>;
-		#clock-cells = <0>;
-		clock-output-names = "xusbxti";
-	};
-
-	xxti: clock-1 {
-		compatible = "fixed-clock";
-		clock-frequency = <0>;
-		#clock-cells = <0>;
-		clock-output-names = "xxti";
-	};
-
-	xtcxo: clock-2 {
-		compatible = "fixed-clock";
-		clock-frequency = <0>;
-		#clock-cells = <0>;
-		clock-output-names = "xtcxo";
-	};
-
 	bus_leftbus_opp_table: opp-table-0 {
 		compatible = "operating-points-v2";
 
@@ -463,10 +463,20 @@ cmu: clock-controller@10030000 {
 						 <&cmu CLK_FIN_PLL>;
 		};
 
-		cmu_dmc: clock-controller@105c0000 {
-			compatible = "samsung,exynos3250-cmu-dmc";
-			reg = <0x105c0000 0x2000>;
-			#clock-cells = <1>;
+		timer@10050000 {
+			compatible = "samsung,exynos3250-mct",
+				     "samsung,exynos4210-mct";
+			reg = <0x10050000 0x800>;
+			interrupts = <GIC_SPI 218 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 219 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 220 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 221 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 223 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 226 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 227 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 228 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cmu CLK_FIN_PLL>, <&cmu CLK_MCT>;
+			clock-names = "fin_pll", "mct";
 		};
 
 		rtc: rtc@10070000 {
@@ -502,20 +512,31 @@ gic: interrupt-controller@10481000 {
 				      (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
 		};
 
-		timer@10050000 {
-			compatible = "samsung,exynos3250-mct",
-				     "samsung,exynos4210-mct";
-			reg = <0x10050000 0x800>;
-			interrupts = <GIC_SPI 218 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 219 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 220 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 221 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 223 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 226 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 227 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 228 IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&cmu CLK_FIN_PLL>, <&cmu CLK_MCT>;
-			clock-names = "fin_pll", "mct";
+		cmu_dmc: clock-controller@105c0000 {
+			compatible = "samsung,exynos3250-cmu-dmc";
+			reg = <0x105c0000 0x2000>;
+			#clock-cells = <1>;
+		};
+
+		ppmu_dmc0: ppmu@106a0000 {
+			compatible = "samsung,exynos-ppmu";
+			reg = <0x106a0000 0x2000>;
+
+			status = "disabled";
+		};
+
+		ppmu_dmc1: ppmu@106b0000 {
+			compatible = "samsung,exynos-ppmu";
+			reg = <0x106b0000 0x2000>;
+
+			status = "disabled";
+		};
+
+		ppmu_cpu: ppmu@106c0000 {
+			compatible = "samsung,exynos-ppmu";
+			reg = <0x106c0000 0x2000>;
+
+			status = "disabled";
 		};
 
 		pinctrl_1: pinctrl@11000000 {
@@ -529,12 +550,30 @@ wakeup-interrupt-controller {
 			};
 		};
 
+		ppmu_rightbus: ppmu@112a0000 {
+			compatible = "samsung,exynos-ppmu";
+			reg = <0x112a0000 0x2000>;
+			clocks = <&cmu CLK_PPMURIGHT>;
+			clock-names = "ppmu";
+
+			status = "disabled";
+		};
+
 		pinctrl_0: pinctrl@11400000 {
 			compatible = "samsung,exynos3250-pinctrl";
 			reg = <0x11400000 0x1000>;
 			interrupts = <GIC_SPI 240 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		ppmu_leftbus: ppmu@116a0000 {
+			compatible = "samsung,exynos-ppmu";
+			reg = <0x116a0000 0x2000>;
+			clocks = <&cmu CLK_PPMULEFT>;
+			clock-names = "ppmu";
+
+			status = "disabled";
+		};
+
 		jpeg: codec@11830000 {
 			compatible = "samsung,exynos3250-jpeg";
 			reg = <0x11830000 0x1000>;
@@ -560,6 +599,15 @@ sysmmu_jpeg: sysmmu@11a60000 {
 			#iommu-cells = <0>;
 		};
 
+		ppmu_camif: ppmu@11ac0000 {
+			compatible = "samsung,exynos-ppmu";
+			reg = <0x11ac0000 0x2000>;
+			clocks = <&cmu CLK_PPMUCAMIF>;
+			clock-names = "ppmu";
+
+			status = "disabled";
+		};
+
 		fimd: fimd@11c00000 {
 			compatible = "samsung,exynos3250-fimd";
 			reg = <0x11c00000 0x30000>;
@@ -602,6 +650,15 @@ sysmmu_fimd0: sysmmu@11e20000 {
 			#iommu-cells = <0>;
 		};
 
+		ppmu_lcd0: ppmu@11e40000 {
+			compatible = "samsung,exynos-ppmu";
+			reg = <0x11e40000 0x2000>;
+			clocks = <&cmu CLK_PPMULCD0>;
+			clock-names = "ppmu";
+
+			status = "disabled";
+		};
+
 		hsotg: usb@12480000 {
 			compatible = "samsung,s3c6400-hsotg";
 			reg = <0x12480000 0x20000>;
@@ -664,6 +721,15 @@ exynos_usbphy: usb-phy@125b0000 {
 			status = "disabled";
 		};
 
+		ppmu_fsys: ppmu@12630000 {
+			compatible = "samsung,exynos-ppmu";
+			reg = <0x12630000 0x2000>;
+			clocks = <&cmu CLK_PPMUFILE>;
+			clock-names = "ppmu";
+
+			status = "disabled";
+		};
+
 		pdma0: dma-controller@12680000 {
 			compatible = "arm,pl330", "arm,primecell";
 			reg = <0x12680000 0x1000>;
@@ -728,6 +794,15 @@ gpu: gpu@13000000 {
 			/* TODO: operating points for DVFS, assigned clock as 134 MHz */
 		};
 
+		ppmu_g3d: ppmu@13220000 {
+			compatible = "samsung,exynos-ppmu";
+			reg = <0x13220000 0x2000>;
+			clocks = <&cmu CLK_PPMUG3D>;
+			clock-names = "ppmu";
+
+			status = "disabled";
+		};
+
 		mfc: codec@13400000 {
 			compatible = "samsung,exynos3250-mfc", "samsung,mfc-v7";
 			reg = <0x13400000 0x10000>;
@@ -748,6 +823,15 @@ sysmmu_mfc: sysmmu@13620000 {
 			#iommu-cells = <0>;
 		};
 
+		ppmu_mfc: ppmu@13660000 {
+			compatible = "samsung,exynos-ppmu";
+			reg = <0x13660000 0x2000>;
+			clocks = <&cmu CLK_PPMUMFC_L>;
+			clock-names = "ppmu";
+
+			status = "disabled";
+		};
+
 		serial_0: serial@13800000 {
 			compatible = "samsung,exynos4210-uart";
 			reg = <0x13800000 0x100>;
@@ -958,90 +1042,6 @@ pwm: pwm@139d0000 {
 
 			status = "disabled";
 		};
-
-		ppmu_dmc0: ppmu@106a0000 {
-			compatible = "samsung,exynos-ppmu";
-			reg = <0x106a0000 0x2000>;
-
-			status = "disabled";
-		};
-
-		ppmu_dmc1: ppmu@106b0000 {
-			compatible = "samsung,exynos-ppmu";
-			reg = <0x106b0000 0x2000>;
-
-			status = "disabled";
-		};
-
-		ppmu_cpu: ppmu@106c0000 {
-			compatible = "samsung,exynos-ppmu";
-			reg = <0x106c0000 0x2000>;
-
-			status = "disabled";
-		};
-
-		ppmu_rightbus: ppmu@112a0000 {
-			compatible = "samsung,exynos-ppmu";
-			reg = <0x112a0000 0x2000>;
-			clocks = <&cmu CLK_PPMURIGHT>;
-			clock-names = "ppmu";
-
-			status = "disabled";
-		};
-
-		ppmu_leftbus: ppmu@116a0000 {
-			compatible = "samsung,exynos-ppmu";
-			reg = <0x116a0000 0x2000>;
-			clocks = <&cmu CLK_PPMULEFT>;
-			clock-names = "ppmu";
-
-			status = "disabled";
-		};
-
-		ppmu_camif: ppmu@11ac0000 {
-			compatible = "samsung,exynos-ppmu";
-			reg = <0x11ac0000 0x2000>;
-			clocks = <&cmu CLK_PPMUCAMIF>;
-			clock-names = "ppmu";
-
-			status = "disabled";
-		};
-
-		ppmu_lcd0: ppmu@11e40000 {
-			compatible = "samsung,exynos-ppmu";
-			reg = <0x11e40000 0x2000>;
-			clocks = <&cmu CLK_PPMULCD0>;
-			clock-names = "ppmu";
-
-			status = "disabled";
-		};
-
-		ppmu_fsys: ppmu@12630000 {
-			compatible = "samsung,exynos-ppmu";
-			reg = <0x12630000 0x2000>;
-			clocks = <&cmu CLK_PPMUFILE>;
-			clock-names = "ppmu";
-
-			status = "disabled";
-		};
-
-		ppmu_g3d: ppmu@13220000 {
-			compatible = "samsung,exynos-ppmu";
-			reg = <0x13220000 0x2000>;
-			clocks = <&cmu CLK_PPMUG3D>;
-			clock-names = "ppmu";
-
-			status = "disabled";
-		};
-
-		ppmu_mfc: ppmu@13660000 {
-			compatible = "samsung,exynos-ppmu";
-			reg = <0x13660000 0x2000>;
-			clocks = <&cmu CLK_PPMUMFC_L>;
-			clock-names = "ppmu";
-
-			status = "disabled";
-		};
 	};
 };
 

-- 
2.43.0

