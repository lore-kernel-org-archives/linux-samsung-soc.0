Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801695;
	b=LA1Adq8m/Y7uGl7GAmO/f/WK3wNOYaOFK8JFpQhCGDWnIOJEvGwPSkLPv/pwFBA9rQkR
	 +YNpb9tkwaHLZHWoeuSJAzREtW5LDNRazgvRSYmeZnx/l//tz09PKY1D1nVf+ZHFYfkMW
	 cKYSHe+qiEtX9p4Tt99DOqWHQC+7tDnwdT0FLuVutL09C9ox2C1g3MyFbwZyI726cCwsa
	 v6LibX51qvo/0jZOx1sCP2Ic8HGTmTVlj1dTuMhVCPCW6ANRtMpk+bFYIl/qTEbuHU93g
	 St1sTQXRa6d08dy8V2+gkKezLHoyeZNSDY3D5pP0YPeS+OOpvZdnXVgdwhO80Y70xOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801695;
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
	bh=gSB5MJFAGW67e7b162FrgJNy8vyvcrSnjJWI3zBECt0=;
	b=YQmDB51VDYQs29O/vJEg3l87rFYvBY+SeslbZJUDdLxeXK9Q1bpSBzeOhDGBJG3czD6g
	 ncnqkpGEKB/ZRuOxP1JGkqH1T/2M6xRSRlf3q6WNz2OH6/okMeoyGgys5i9c6BAZJbgP6
	 M7wDVTPqkTZnqEdRHa2B7EtTKBu6CmrgviuBrwlLWxrKLBUOMFfvNSEvaeOCfxGwu5TPX
	 zOh79LEibJvYPVqOFtGTZpS0XCWH6nGXFcdbyAqbiTHkWEsPyXuKU3XiA7szrHM1SXIEy
	 +NBurx1SKTwgxyDcOpDmCZ6cc5E7nn6yEYRwnatccpUzbALNkA08Zsd0bQhGZfjNASA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=CS7HdPx3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.45
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013045.outbound.protection.outlook.com [52.101.83.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9646606E28E;
	Wed,  9 Dec 2026 07:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9646606E28E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=CS7HdPx3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d0h4CJEX+Om7hE5E9QDgpD0g/V5Lvooj8265DpBJZC8oORKB5CaHInWGj8fWD7Zd49AVGTHOrNoIRiNOExV2sYnZyJAfq9i5pBjHn/fX/No714TM4lbsGI2f4HF5ytsaNIOZSaX57FM8tlAIgdxP0z8xjrNj2d2U6R/w03DReWL09xLx58R9WDimbIeov/POajU+Q1hcYscPnLdU+abYktUkA36m28+arVZo18emOCldy1+YilFbmlDbDnN1RDJiRZyrUaydtNlgfLxyRRKEGD7m0LUmkdJrSxarLOeFUCfDN03Q0utWkAHigBxgXhdCBw9OuIURvLiMEeCQ1ek4Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gSB5MJFAGW67e7b162FrgJNy8vyvcrSnjJWI3zBECt0=;
 b=X3vSurN/YCrb6rg2zHotyT43jk93x0vIMf0yh0ywClXWfMrVYoiEL8wHELxjDQbxn7M/ehh1gRgJr7/ZoMSCGcuXJrnhWQGHrbH3lNz5pKjTf9YUPK9e1lLAAPIokWSVcQT1dOzYJreEKH+ztBRNToD7XaPNMFmlwQDoLIpT6gz5pEcoqZ4g2ZZAroXL0CSc/UlAuWQvEB+q6cEZRBrCBRvq//iCny+JydeQ+k6pNr2EoSObXT47zwx5uGKj4aOrDrBuRcqL+iClKTGxawTHMzIvtLgvSQyAcw/mw0gtZmJOz7Lr+YaWS2NkUoixG3FTU71gRXriuz+iZ/xopTP4MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gSB5MJFAGW67e7b162FrgJNy8vyvcrSnjJWI3zBECt0=;
 b=CS7HdPx3w97Ycm3UEyNew+t2ESax/1tvAfWimGzya/L4D3HmYxUGHUNFrytycX1GE953DxmVGhAsF+F3V1TL5k2E+2O/0clHFhXS4opylIwMrBJQjPOy5bbzw0OWobHn07hbUZB7ZpFUF4MsXYlTl7fyYQK7UoFFn543ooII140=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by GVXPR02MB11040.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 07:34:48 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:47 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:25 +0100
Subject: [PATCH v2 22/22] ARM: dts: samsung: exynos3250-monk: sort all
 nodes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-22-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5480; i=henrik@grimler.se;
 h=from:subject:message-id; bh=e/IihZYe3EcTYxK/NC1VhPQmcI3scCL+kPq3kLnqaaY=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQR2Ve/7hXzHnQ4d8eoYTETZJRZlQbIR0PTP8
 kd5wTwFfJeJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEdgAKCRCwB25JC3Fh
 a8FXB/0Tc0fUBmvph7bS8ehcqfn/rVD/AtnZzGYUgHS5VCkFmUex4zji55kJ4JKHKoQ9LAa6Mo8
 doquEaYbNuz8F067qls8wwb0VEagab/xsF4GW0uS9r0EatTEK0DqGRSZrL8aAciAaRLCKI+sFKX
 So5EH6sJOtA1NfqC9bqR/9De4B/mvnfvIn1HYZUGww0Zx71R7cqRjGqPbC5XdeOH2KNnjEXJs2F
 jP8zeWBymxYnDeAiS0Jnt1KZZ7Z2jIT8yfOQ3KHJ+WDeBoEN+J2hgMhHN8/y/GjpGAgnHvzPYr1
 uK6iAzP2jbCPeP0HmPGc4TVWok6i6nV0Jj8eRsBHFoa+s3O4
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0018.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:a::32) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|GVXPR02MB11040:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6fc44021-1f33-4b43-a955-ef5d47937efe
request-id: 4bac7908-8699-49c4-06f2-08df55c6e6e3
X-MS-Office365-Filtering-Correlation-Id: 4bac7908-8699-49c4-06f2-08df55c6e6e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|18002099003|22082099003|10067099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	f5KRgJnKGX+T4S1CxNH1Xp9BALocLYLmkzz8Xc1mE44AvfPk4pl2RQMSDRQxMfec6IEYYuywYc8X0uMMO4SGacmTNG/qK1j/ZKfKzF9Pd9o9AYXm+mXTfqynE8BXsQgU+YJW6Mcl99x2jTbSfgoAr/v+juZmH+q2+C1uhqmTJUe4bF/1M+oa8lyeP5Rf6Ci9/d7ygdnjr7c1sFpUDIvFOvuhwSCGF4IcpxRANcYo+jNlpg/yKpn2dN86txE1ZSXyPcXJztZoNxzu6kfbxSUpmpXY/chjVHS4n1QvjyDKWZWqsGIkmRQd6UkNtAT5CBuYtvICh23/AiHPzZfOcrX/3jFSVQC+mnE/88VX/FvHf8oXE+1dzXucX5fIizXLsGN/fV7dnGgroFOTvSH9e2qmCE2JcPz6XVKMxShrGCQ0ayPh7sYLhKaJBbzPtf6jm5RwU2pt/OrpLFjLvv1Yz7ClzHxLk0NO8T0N+bDR5mVeHcEt6SyNmKpqgOsoFAka/qkX6IB5Q1pCZNL5TpzjqJJAdk2eibHqHJ4deB/rMeK1HrPsRKIilsODKKo2QWneDyXbbsqH4SvVgasmZTT1lg3Hk1GbcG6v68KqOt6p4cyFxLhHwGH9YaL4wP/I6PXL0PFRvcYFN/BL14iJnXkzwo1UGF50fHBnWKNEEIomVVJJpaY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dkxsbzdQc1ZaOW5jNk1aVldZaFc1eTEvL3NtQjFRRlFxbFc3ZXNSdVJ5UmUx?=
 =?utf-8?B?a0g4UDFSaDUyS1NtZURld3RqWS8waFlSeUpmTzBNZ21aYkttYXppZE1GYSt0?=
 =?utf-8?B?aEJTRzZTaWZiL0NJZzA2SGpYbFZmMVdic2t0ZERzWmYrNDJVMGtoOG0zSEZO?=
 =?utf-8?B?R3RLaW5LRkpKdU51K21PU0FuUmt1bEw0YTMxZHNJeFAzako0MDl6R3B1ZFFI?=
 =?utf-8?B?bEt2eFoxK1NhNTJsaE9XMlBFSWc5YTNDL2k4QUZjamR4SDVMV0VsVmFjbUEw?=
 =?utf-8?B?OG5SYmVpYjNualBiS1lhdmV3dG9XQ3lWS2I1YkIzczg5dWVGTHVpc1BFZXRr?=
 =?utf-8?B?TFVvWlZNM1YvQmVBQnJZQUFBNThNOTBpK3dKSEdMODdieUdUWHhlNWFhVURq?=
 =?utf-8?B?cTB2N2dtOVZvWXlPUk5FbE9QTUxxc2NnQk1pL0hnREUzcEtVbDcwVmVzNGdR?=
 =?utf-8?B?ay9Ccm5OV0dVQXJ5cmpqdlNWd29CVE44QkNLYTRET3BkaEZubjRWMERpejRJ?=
 =?utf-8?B?TVdBbHpSQ2hTWmxoRnQzbHNxMi9pOUkyMXR0TUtxNzBLN0twd2ROS1V4cGJY?=
 =?utf-8?B?V1hVY2ZyQ3dEOXhxL01PeHRWdE83N2VhWFg2aDRqU0FwK2dXd2poVDFEQURk?=
 =?utf-8?B?OGR4MkJybm1GdTIxRk1hdTVHZEtwZkxFdnp2NWl2cUpZNkgyZWNaT0lYWXFO?=
 =?utf-8?B?d0FldXoxdDNCZzZoUkMrWU5hS280MGc1QlMvYVA5R0NValZuY2swWDlwNnZ1?=
 =?utf-8?B?cUpQbHFLZy95RURqMTNCdmYwZlZIYmtBS0RSRXZSR3pDcUdSNDNIK1dQZ3NH?=
 =?utf-8?B?QUxBMnl6SGhFeUsxUFJzUHZjSVUzeGJqc2xyamdoK3FBalJhajlCU21tKzdn?=
 =?utf-8?B?Lys2TUdLN1J1Z0RPUDV4bS9maTBDUXFTT3RSVEJOS3ZBcjhrRVZiWEh4QmtE?=
 =?utf-8?B?dE11c2ZDaDhWOFo1RFVGT3hUVy8zdGtWMk5vRFozK0l0b0dHRFV6MEF4c2l5?=
 =?utf-8?B?TDc2OHhTd0xXa1dXSmtLcngxS2JCZ0FIblRqL0FoMzNxbWtoNTJGNnh5eFE4?=
 =?utf-8?B?a2RsbFN4dzc3RUF4QjJmSTg2V28ra3pLdDBKWmNCSnhvaFhkU0pHTWxSSWZG?=
 =?utf-8?B?QlpTUS9MSThjbldLemFJNFJTRGxKZmN5WGxRVGNReHF2NEhGVWl0T0E4bWVk?=
 =?utf-8?B?VVZUU1R0RDVRUXdHc214WmxPTGp0dXNTaDBoWCt5UzVvdldFUzU2WlprMTdK?=
 =?utf-8?B?c2NDQXNIcDJwck14VXZrTzhDRmVTRXNLb1RZK1paYmFKdm40OVBGWkNNQ0wv?=
 =?utf-8?B?OE1aTDVFakJIQmN2c1NkN3dPUUhhQnVlZVIwMFRsVm9jdG52cXQ5b2owQ1hM?=
 =?utf-8?B?eHBZeTVnaVNpZlovYmFPcVVpYnM2RU5Xd1lCQ1JsMjRGNmk4NlZFRU5INENO?=
 =?utf-8?B?S0k1ZTVzYTZmQmE0dVl5NTRVUFUxWTkvSVRQdStTNE5jZ1d3ZUVFR0tYMU5k?=
 =?utf-8?B?N2tJK2hsTkxWOUsxcFIvcC9KTjBudVJjd2pxTGpDNmhOWGVPVS9DRGErNHli?=
 =?utf-8?B?TWFkSWswWmdoZHpWeWZsRFlxdDNiMUJOWjJWNmhWM2c2K0lvWFFYeHJoV0Rm?=
 =?utf-8?B?Uy9rcjFTakpVVk5RN0UydHR6aEdKbFRiTWpwcTlXVzVWd0l2amp2YnFqT21T?=
 =?utf-8?B?blgrdm9rbC9VbHljTEhKZGpVTWdNczRDTERsZzBBeWV2UnFqWWdhRzZhMWox?=
 =?utf-8?B?cVNGZFlnU1RPYXZQL0MzZHo2NVNiZVlXdVN3MDdzV2lvQnlPd3N6MzZGMnp3?=
 =?utf-8?B?L25TbDk3aEhTZHc1L1BXL1krWERJNkxTRHA1TSs5cDVKZ3c4VjZqYXU3UEN2?=
 =?utf-8?B?NnVBVVB4UXBvSmV6RUhTNFVacjI3bU5ja2haYnZ2TUo5VUk5TXFJWHhZamt0?=
 =?utf-8?B?TkE5MktzRGs0WUFycTVGaUNSelI0WFVER0Y4ZTNEaE11NU1QcGVFRzJrZncr?=
 =?utf-8?B?Qi9TdXRaVUJPZmhpd0VxcVQxK29zU2p5c2kxNHNTam9INW9qcyt0SC9kQUJj?=
 =?utf-8?B?L1lwVXN6Tjc1cWlsYmZ2Zzd5Y09DYjdtdjA4aVp6ZzJsTWVPZzc5MVdWdzN1?=
 =?utf-8?B?cmNXYU9DN2xjbi9VQzJHOUl1WWtzMlpicUpsUzVqWkdqbXJ1bnY3dmFrL2Np?=
 =?utf-8?B?Y01hWSsyWFBSVWdkd0JCbXpnWGd2Y0N4ajlXY2NNcTFETHVXTnNNL2pLOUI5?=
 =?utf-8?B?eXMvMjBmaGZ0M0k4WmtHK1U4MXYrUUxTdHJhaS90aFNXV2NUcjllZVVKNVcr?=
 =?utf-8?B?MGNKQ3NkUXlGbndxZ2R1cW1ZWk0xRXBPekxQNkRkNkNZSUNldTI4QT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bac7908-8699-49c4-06f2-08df55c6e6e3
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:47.8857
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MVSBtHyLMFLPIBUoirUmsviScBX1rFK+7aQZcD2UFWKQUN1mjG+Kz1vvf8HmX6h6oAenZ/ASWgY/WDAAkVNnrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR02MB11040

Nodes should be sorted by reg address, or alphabetically by name in
the absence of a reg. Move around monk's nodes to achieve it. Fixes
warnings from dt-check-style in strict mode like:

  samsung/exynos3250-monk.dts:33: [child-name-order] child node 'firmware' out of name order
  samsung/exynos3250-monk.dts:59: [child-name-order] child node 'i2c-8' out of name order

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-monk.dts | 128 +++++++++++++-------------
 1 file changed, 64 insertions(+), 64 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-monk.dts b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
index d4b6dd26c2aa..ceb6e07fb1f8 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-monk.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
@@ -25,11 +25,6 @@ aliases {
 		mmc0 = &mshc_0;
 	};
 
-	memory@40000000 {
-		device_type = "memory";
-		reg = <0x40000000 0x1ff00000>;
-	};
-
 	firmware@205f000 {
 		compatible = "samsung,secure-firmware";
 		reg = <0x0205f000 0x1000>;
@@ -47,13 +42,11 @@ power-key {
 		};
 	};
 
-	vemmc_reg: voltage-regulator-0 {
-		compatible = "regulator-fixed";
-		regulator-name = "V_EMMC_2.8V-fixed";
-		regulator-min-microvolt = <2800000>;
-		regulator-max-microvolt = <2800000>;
-		gpio = <&gpk0 2 GPIO_ACTIVE_HIGH>;
-		enable-active-high;
+	haptics {
+		compatible = "regulator-haptic";
+		haptic-supply = <&motor_reg>;
+		min-microvolt = <1100000>;
+		max-microvolt = <2700000>;
 	};
 
 	i2c_max77836: i2c-8 {
@@ -70,6 +63,15 @@ max77836: pmic@25 {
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
@@ -77,10 +79,6 @@ extcon {
 			regulators {
 				compatible = "maxim,max77836-regulator";
 
-				safeout_reg: SAFEOUT {
-					regulator-name = "SAFEOUT";
-				};
-
 				charger_reg: CHARGER {
 					regulator-name = "CHARGER";
 					regulator-min-microamp = <45000>;
@@ -99,24 +97,17 @@ LDO2 {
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
 	};
 
 	thermal-zones {
@@ -136,6 +127,15 @@ map1 {
 			};
 		};
 	};
+
+	vemmc_reg: voltage-regulator-0 {
+		compatible = "regulator-fixed";
+		regulator-name = "V_EMMC_2.8V-fixed";
+		regulator-min-microvolt = <2800000>;
+		regulator-max-microvolt = <2800000>;
+		gpio = <&gpk0 2 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+	};
 };
 
 &adc {
@@ -219,6 +219,41 @@ s2mps14_osc: clocks {
 		};
 
 		regulators {
+			buck1_reg: BUCK1 {
+				regulator-name = "VAP_MIF_1.0V";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <900000>;
+				regulator-always-on;
+			};
+
+			buck2_reg: BUCK2 {
+				regulator-name = "VAP_ARM_1.0V";
+				regulator-min-microvolt = <850000>;
+				regulator-max-microvolt = <1150000>;
+				regulator-always-on;
+			};
+
+			buck3_reg: BUCK3 {
+				regulator-name = "VAP_INT3D_1.0V";
+				regulator-min-microvolt = <850000>;
+				regulator-max-microvolt = <1000000>;
+				regulator-always-on;
+			};
+
+			buck4_reg: BUCK4 {
+				regulator-name = "VCC_SUB_1.95V";
+				regulator-min-microvolt = <1950000>;
+				regulator-max-microvolt = <1950000>;
+				regulator-always-on;
+			};
+
+			buck5_reg: BUCK5 {
+				regulator-name = "VCC_SUB_1.35V";
+				regulator-min-microvolt = <1350000>;
+				regulator-max-microvolt = <1350000>;
+				regulator-always-on;
+			};
+
 			ldo1_reg: LDO1 {
 				regulator-name = "VAP_ALIVE_1.0V";
 				regulator-min-microvolt = <1000000>;
@@ -380,41 +415,6 @@ ldo25_reg: LDO25 {
 				regulator-min-microvolt = <1800000>;
 				regulator-max-microvolt = <1800000>;
 			};
-
-			buck1_reg: BUCK1 {
-				regulator-name = "VAP_MIF_1.0V";
-				regulator-min-microvolt = <800000>;
-				regulator-max-microvolt = <900000>;
-				regulator-always-on;
-			};
-
-			buck2_reg: BUCK2 {
-				regulator-name = "VAP_ARM_1.0V";
-				regulator-min-microvolt = <850000>;
-				regulator-max-microvolt = <1150000>;
-				regulator-always-on;
-			};
-
-			buck3_reg: BUCK3 {
-				regulator-name = "VAP_INT3D_1.0V";
-				regulator-min-microvolt = <850000>;
-				regulator-max-microvolt = <1000000>;
-				regulator-always-on;
-			};
-
-			buck4_reg: BUCK4 {
-				regulator-name = "VCC_SUB_1.95V";
-				regulator-min-microvolt = <1950000>;
-				regulator-max-microvolt = <1950000>;
-				regulator-always-on;
-			};
-
-			buck5_reg: BUCK5 {
-				regulator-name = "VCC_SUB_1.35V";
-				regulator-min-microvolt = <1350000>;
-				regulator-max-microvolt = <1350000>;
-				regulator-always-on;
-			};
 		};
 	};
 };

-- 
2.43.0

