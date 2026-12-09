Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801680;
	b=uWNWNITCe+gCfz6mQvXDFjrgILQ0NScXeuKDUwLxmz1Iw3IQ/N9R8o+aPq5jIKwmIbvX
	 NjBFcRJW7s0NSFcFMZlWTQtqHzMBFQVAiKlOud4v/8DqswYnK9PfBqfxF5GYB6FF6XxCq
	 QcBg9vcZslbmPIEDQvwtHiFJGtzAMm6W2kY2ltlPXD7v8CVwPMgkDuNZVvexhoBryocYA
	 U/6xe4X2B9uBYHJffJwPxlz/LFV1TOaSjM/RSdiSe+/WXUCtlgTyPuxlCE5U07RFJ54+5
	 QzjR2eJ0wtBTp4Pazyljoo/g6VoX1p3PaZCqCpqrRFjG4GokOedD7paFlF2r61ByBRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801680;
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
	bh=IGdeAK1Gw57U8zpoJqvmdBcyvi3kcCNRCknNQKdylYU=;
	b=DP7w9jkZRQmWrNMY2DHcZbI689Kf4QuarQbE2YJUDSJf7DqECjxh874J0GN57FwdoYHg
	 KpnUtXSyTFoKWMfuI3BVhIcjCMpLeEBGxh6LITko+JamyrlbP6WeFFGYupj4CevO3E1fQ
	 jsBun2ws6LD8yTee3WJg0ckItTNE+1KHfmJRURQuw/PJsLyOCAICejuhR9yrZAlhU0m/g
	 YJh51Do5vn4IyY5SYGc9HWIEs7V0B4vdajzYVJyd0wmvkW8MboRriIo40sbeTwXjWcNY/
	 GrG37l2r13XaST8gfh9kciA0ZSrd7TY1reZMQCoCYCS7CJnmqQAonnXDCcqGab3YK9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=oHgicWoM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.45
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013045.outbound.protection.outlook.com [40.107.159.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C1A606A6A3;
	Wed,  9 Dec 2026 07:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C1A606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=oHgicWoM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EMUAemHLHMVZAEYXAt9CGPL749IXHO6kqmFdSEkuCOHI2bLUP9xDdq5c72GORaVwsxsO1tDNL2Kjwfsi4QavquzoeKfWhH+OeuPJRerDNby8jOQf/oQQPBG+LWPrhyN5xc8bb1TyOEpxNHGqEMcL+oZFdM8v7LEoPhNdRTYiHCWa2WqT/4Nar6WTGidT6Dy/qs2mXkBoofJ684KcRc8WSWEEl+RHNacD6HBZQcDsuU57KaRTaakuXxbkE0so0+ooJvYtrOOYZCyo32zIhKSed0v0NhoQVO22yOAPFYPNtG0sU8UsgX43XrQQlYly20g4g4KdLl/mtWLgaeL/rUyziQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IGdeAK1Gw57U8zpoJqvmdBcyvi3kcCNRCknNQKdylYU=;
 b=gB2u6HWMSvxq1Pf/NnaA51ItSmWH3OPsWt3OYNEsAuGZ/mU+v9dfCoDLlJLHnjJBH97+dWSJuRAHlW99pq2Z8YaBHLZHXkRFPYDwBZMnQ9Fs297zxUaTeMPXk0a43j9FM/at7GAUL45jv3W0JRnxu95uqUO6/pKaPPXGjxm8CVG8Hco0SIjMF14JwXIDhCNvKdmyC2snNI+bjsEWbwa7fFtFUvgPP6Zf0DD/YfYgxrNCSrXIuskZEPOMqrrzI9ZDFNPknBkksOg+tpHVF3HqRrJDYnhYH33Pi+12aewX6cpAY/fryUnMTB43dFL13esbwZVL5i85LyS7cxcUptEBdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IGdeAK1Gw57U8zpoJqvmdBcyvi3kcCNRCknNQKdylYU=;
 b=oHgicWoM7b3LfRrE+5aYkp2vQUUcIrtY3mm7E8C8oVxc+2fAozEGPxW78Rf8YSPi5sJouVKTb96dIj/3dX0QusAkHa4lcIXe5zURVP/tArpOZ1OqI4t51FQoIYnp3CjaMacxybzMgst2coZLy7lXiCEU/fPfUm8BSAg+mf6S0Eg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by GVXPR02MB11088.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 07:34:35 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:35 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:16 +0100
Subject: [PATCH v2 13/22] ARM: dts: samsung: exynos3250-artik5: sort
 properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-13-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2653; i=henrik@grimler.se;
 h=from:subject:message-id; bh=OhGc4IdIw814CisGbFvEWs/G/IHE6Xn+sqyoVRIRBKM=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRlxxcOy0L/vN5oXLWcrWr9LXpn+mfIfpRa3
 zFiYRVSE2SJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEZQAKCRCwB25JC3Fh
 a5ViCACtzS0FpkCyOBdaea3nVYlTBmY6Oj9YF3EAW/pJVQjEgMdvpx/9mIe/wthINNhTDsBpiQx
 8bveL8eJK1hhY3tbJRH7I1uHg3of+fh07MkqEG+3Jububk09894fTtL4dTaz92+ntZa4nyYyUeY
 ouDjW7WxvfWhkJ01/OlbTmHUYZpO29zkNDrdMqQLvJzGfi39HAyuvtwKaIJGMnsJiHLJ+qhpEJy
 710skTz81OZB2QlGOMiAIxIzfIrHAnSuXai5oOBBr+/zREQSAqze44IZ6cYnMtYiR5sQeewJzPQ
 t1bUAPN9sD6FFssiOAeJGVvPulzzorGEa0P/oyxI/XFsQn3k
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0024.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:a::13) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|GVXPR02MB11088:EE_
X-MS-PublicTrafficType: Email
client-request-id: c0d174d6-30fa-41b1-870b-ea24f3d53032
request-id: 2a00c994-c71a-4b2a-9097-08df55c6dfac
X-MS-Office365-Filtering-Correlation-Id: 2a00c994-c71a-4b2a-9097-08df55c6dfac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|56012099006|261021135927099003|261021123027099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	5kMsUCtsWvdfNFCO4+3MRoxqRm4m0r2RZNZj/6j7FcRcpWvLPF20ez0xXoxF8qPg4AUiTw4j7eoa3UZvG6w+wn3e9zE09G2RNr7Pt/icBKlCz2GhXbVmzHqj5ZdxmuBKrSnzfyX/T8ruJwXnOu8L43IIO+7qoCI2eRHNsuiCAz9VVmFB2lSzCXyGtpl5QPixY9K2IWV+M3E8GSqqt0PuJ8BLAXZSEuFNqX2KRknC403VxztOvnNJPCCAlyWgCTnfuyww9EcxanWMqGn0+0h3en2zlVCKWOdO5Y9w9tn+vDqvG/cLWvJBxUfhP9bd+8RDzXvmydI2/fZnCMHUuJLkpkRn+A/AIN+C6OtRlR05C6Ruo+WZGzSHvcCRgIkZJ7yaqhNjw9tEuUbSzhurSX6mGa49JlZzYM9Wq0to/iHc4ZGXnNOzlaOl5WR3L6vPBR76NX2GBUG8kvNiZgdHUms5v9S26fsYXthkcF2B2oGmLnU1t8mL4zN8fkaOFTXomqb4C5M0EsFpJNUCxAj6+qVncKRRWyrO9IB6rZhj2YBpq9/VQwm+5hGdgAEBammW4NEKx/elUPmUmbnkRNtJCehFAtLoPHwq6Fg+07xE0fDF92Y7gy15J19BMKSkXYhbYLXzxOmn42Pk0bApSQUrIhN8nSB5SLzpVOQDsjQ7l0KqFbo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(261021135927099003)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RjFlWDhyMkV0T2Z4cktiYTdRMytZaVBpNFc3UDFiZEk1cWtTdnVUcGs0Rk92?=
 =?utf-8?B?SW5uWTIvMlRUWTZtc0YyNCtLNEQ2dTI1VFIxcEZnNVROSDNNRXo3dWF1OEJW?=
 =?utf-8?B?TW5lVUlVbzhWYVUyNU8xNFhMUzltVXVndy83aUJNa1ZFeXVhaHM0aEJlQjlU?=
 =?utf-8?B?a0NjcnlJSkc4UkxzZlBYQUlTcWJLRklRTW9SdDlhcEVYcHBLQ1JDQVFnb3pY?=
 =?utf-8?B?K3RwY2l2WlVhSGJ3eHJIaWRMaG1HbC96QkNZbnBDNnptUDlRS1k1Q1AyVXZq?=
 =?utf-8?B?bW84SzJ4NkhIajdCa3JkN3BBL0RHeWlBV01hRmxoZGYrZHRIZEZ2VWYrS0hh?=
 =?utf-8?B?emNPR0pqeURzazFWYXkvRW12QXphZGJkNzBlZzFKSlRJS3MrMnRyUnp6anNX?=
 =?utf-8?B?NWhZRkpES3hYT09OcWs5TmF5WE9uSjdXY3FOT3NKQlZ1eks0ZGd0NGtmSUk5?=
 =?utf-8?B?QkVkV3Jqc1lPdG51eU1ySlhQcFFVRU1kM2JVNFVxWm53U3lZTkZtY0xHblhu?=
 =?utf-8?B?OThhZkROeWROdzVYaFgxbE9MMlVYS0kwVDUwakhtMndCTnNUUWpvaWhTd0RH?=
 =?utf-8?B?dnhTNHU3Zjkra1RvaWVjblhia09hN2dqWktTOTNESHF6T1ZWTm5NVG9VaDV2?=
 =?utf-8?B?Y0ZsaDAwUW9DUEM5MGxtanRiZDFyekpRN0VNN1ZiMVBLUDBVRDVXTVV2Yk5z?=
 =?utf-8?B?WmhrRUFSbXUyWU5hUE5SeG9yaWlBaTRZODRnU0t4V0ZwaW8vYXNSWXIyS29S?=
 =?utf-8?B?OWZmV2tqSTdTcmU2YWdyNTcvenJ5VXBldGVEenBGZU1GWWhKR09YZUlUcDRs?=
 =?utf-8?B?OEd2eXV4R1ZZMDQvczhJbFh4UlNiRmNYNXBXTitLT08xdG1XelJRZW9ZdUJW?=
 =?utf-8?B?YVFyRHZSWkN0L1JqVHZYTldwNE16ODhxd0pST3paMHhvVDc5K0tGREkxT3Uw?=
 =?utf-8?B?bEJuMWZYdmVhYSs5cFl1aCs3UTFIQ0RWSGltQmtIZkYwc01nRTU5TFVtMlk4?=
 =?utf-8?B?U1VSRGJqQjJZZThHOFplY2ZsRmgyV3VCcHp0SFc3Yy9XSW9hRlEvazl5c2Ux?=
 =?utf-8?B?YVgzU0VGd1BxdzVWUTdqVjZSZlNDVlkyNy9BRUc1Y1owNUpGeExGOHJORWZP?=
 =?utf-8?B?YXpvTDlCNlVHbzdtSms5UjI5UTJNNVE0MTNZZmtjVUVyTHMrcytFVUZ6NzNv?=
 =?utf-8?B?bDZtelNWM1RVNjkwOU1pSzZYNjdjOUZlLzllem9HUTI2aFl4U3hNaUJialFC?=
 =?utf-8?B?NnVpM0lkQW1oenlVVTBZbXhYYXNnK3hqd0IzcHNueFhhU1pPdWVoOFFvTXRi?=
 =?utf-8?B?MWlpMFNaeUVwQkpXS3p4Q3JFZEsreGt5V1JORDhLS05nczFkczVXdW1Wc2k1?=
 =?utf-8?B?eGlsV3p2dnRseGFiNmZYdVpiSlJNaWphYWU3bkt2VjR3TjVreTd0OXpkaXpr?=
 =?utf-8?B?alFYSU5ic2NtSmxzN0x5UURCQVd0YUs0eGgxaUI1M2hMZTJtZmU5a3JKcGtm?=
 =?utf-8?B?QWh5UFpLTGJiZm5KNDJaUTVwUHl3TlJ3bkdiWlV2Rzd1eUcvaVQ2OElTRitj?=
 =?utf-8?B?eFhMcmc2UkNFTCtJR0c0TndLVG5OVVhZNXFIWE0xS3lyaDVuNzNlU1NNZ1Qx?=
 =?utf-8?B?aEVjci8zQjVoelhzb3d3ZlgwajBIR0FFMit2Uy9BTk1XN0RPTG1tOEpGazNK?=
 =?utf-8?B?ajV5Z1ZJeVRhOWlBNXd0QWx4TFZLQmJmMU5rWWRYMDdOcEs0bTFHNGt2VGpO?=
 =?utf-8?B?QysyNExaS0tCaFptamtwQlBHOERBVVh0VUNBOEhZYXJLaWdKVGw5Y0IrLzF4?=
 =?utf-8?B?LzhJN1F1NmhweHZVVWtyS3ZyRDBlS0xGVlAwVHdQMEZ5K2I1ZWRDeXFsUWl0?=
 =?utf-8?B?VnhWU2tsQmFOYVE2Z1Z1dWUyQ1M3ZGZXSE9sbU4wMTd4eGt3NzlLc3QvOGx3?=
 =?utf-8?B?VWRrZlA0TTJ2OUJZZW9ZSkQ5N0Y0VThSazhvQ2dzREsvYWxRRGlVZUdtQ0hM?=
 =?utf-8?B?Vjl3clN0WFVFaitYMlQyblFneDdXRFFqUFhXQ0w4V3VONG1ydW9mQTNOSzJU?=
 =?utf-8?B?NjdRTHlyQ2owRzdHN1VJUU1zejdYN09EcjJzenJLODdjRjY1TUJtcE03YkVU?=
 =?utf-8?B?OTJTZDV5VzA5a3VjYVhrdEg1ekZGcUl0STd5dmgrWng1RC9HZVUwbUh0NUh2?=
 =?utf-8?B?OTYyeXRhR1drUXdtSHd0OURyb2xpaXQ0dlFWdG05aitPa05sdFF6ZDdSTFp1?=
 =?utf-8?B?Q1Y2S1JKSnpJblpOanhEdFJwcVNFQ01lOUJRVEgrM1c4OWVWbVdBeEQveE4r?=
 =?utf-8?B?OE1nZjhnZ3ZRMWdpb2ozZTAwU0gyUERvN2FBYmtRVXg5RHRsZU9hZz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a00c994-c71a-4b2a-9097-08df55c6dfac
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:35.7898
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0LWcVeDIblipqC+Oo1R4SrLmMEhaar1/LdIMbMWlfpwBMjTL3phrD1HQ8Rc/GdtTgQYOnZyh1jusUa4Jr00xkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR02MB11088

compatible and reg should be places first, the vendor prefixed
properties be placed last before status, and the *-names property be
placed after the properties they describe. Fix it up, to make the
nodes easier to follow, and to fix warnings from dt-check-style in
strict mode like:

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

