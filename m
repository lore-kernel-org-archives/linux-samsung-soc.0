Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801672;
	b=PFkQpQhdnZxMhh/NmjGh1Z+s/E0XQh++b1B/eqaCuXhNuVl4R/tGlFJVf7yJLSRPkPoW
	 kfMTStG312E/Z3kebvFG60EO0CBdjX0CCiByYSu0Bi3XSeWiipWWqMLdI2PTAodwXu+ur
	 iyvxnnAmMBCGDjsiHKwr+F3BJIADLG8Q36Y9EswGoYj2mX83CsPiZy7I7M2IHRzREysqs
	 8VfrhytO5hyimcMO+ZD0muDCH087aFkGvytpn3Vt38OzD7/k9J+mX/CLAAa8U2OKtjEIU
	 8x4QseWDrf3TiOQY3Oxy4ZGawNxpt3x823LMXzil70Jj5ok2kXqiRGWUyIHHShqf2Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801672;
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
	bh=XngTh+2Ii1ErB+8y7ES4i3EBr2p0rHXpdT0s+/xJVw0=;
	b=z04T+DPz08i3hjOdK87mJziN/V6Qqa1G9ntlRw+blyj8Qhm267iMQ+Vnnrk0wI7fH0HC
	 sTMN2hYOlZi1hEbjMMNZA18Zp+gT9mktt+CCEpx5sFYboEpVbpu1tP/LNF40vX59z49Ex
	 KbYB1KFYGjo1P00xZSijRLQsFxvgnVrcAGudrz+le/Q6TZQ67mFt62rQ6R6ZaMN3kLjs/
	 IHai5QRDU4vxkj5uSG//PpGeOOWIEfA39jeB+XGZi37Yn5E7l4B2xPoOXd1THp9zrBJxU
	 xXYn1OMnJ0LROYB2KcwfRFr+krFuf4Qc/zo2B0eIP4wVeWhaZuc3GYP27NuJmfa+CrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=QaQfrqRW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.50
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013050.outbound.protection.outlook.com [40.107.159.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5FC606A6A0;
	Wed,  9 Dec 2026 07:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A5FC606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=QaQfrqRW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NhaYr8zT9wCNxYXe5uatCttiEMYTRDXyKIBiVj+6LfhXbyP2oP2Qqo5KTk3u0yDZYR2mTjP1AsOrte1cji9eC3A5hlT9bo5KrBYrE4LB1DH1f2IqZkHNqlzJZetrLVJ3EALJctHSnN5qxLOzHXP4CTEGAn5y19ifz7QCWPlZpjr8p0npNPI2/xOkALBs3sFGiJNW/7xKYLzGxPSbyeirzUzydQWnzo4EL1PJW11ypN3W98ZlvJaPH74u1q2KHwlcTfFaHBBUAfqDv4vCmgcDASzXWZS+VhF12VReWP5AL5MtULniOVB87G3wlAKC+db2D9nyY+DpMANo6d0Pa9vjeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XngTh+2Ii1ErB+8y7ES4i3EBr2p0rHXpdT0s+/xJVw0=;
 b=QA26Rp8doID6E/ygBMrhyv1tfByH4WIH5ymDP7Mn00GY1D9Y7D4zAUAzaPQVh/QPhFQ0ZDSNSAPPaNQz58Aw1fLm2RchJATLteToaT74C/P+fS316FFyhiuA00ec7cKdhuoOd4tW4p8cWTuE8iSq664TGGLy2N76UHZCM1klUiit/+Jah/X/EmvAAbQ+D+u5WukjIaBxSgzmhPCfWmEEj+4fknCQDokSZ2Q/v5pAs6YwXZB0Yi4/IpB4VWdac9h/OS+T0DoCv70Bh3LrqIM1GaC4G+3uQbpH3SIj2JLt1SUZ+2LIZuWw+Xup0LhSefbMjv4xGn8oUdM1xEhl4l972w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XngTh+2Ii1ErB+8y7ES4i3EBr2p0rHXpdT0s+/xJVw0=;
 b=QaQfrqRWetQSjhj5EyBrXCw+MN+Pi1IFaS8MMUofu0yQxR2oBPrNyWEWiJmihoAGlvEFJjj7CwpK4zQOYmM0bcD240zpzNXIDtVLl+gyjCPozIkzktyRaj8WiuT++XIRqtKhCJwjtGVtwKdi+8aiq/fspx75985YPNxCc7ibXS4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DBAPR02MB6197.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:26 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:25 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:08 +0100
Subject: [PATCH v2 05/22] ARM: dts: samsung: exynos3250: sort all nodes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-5-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8940; i=henrik@grimler.se;
 h=from:subject:message-id; bh=CBXG8Ageo8NgLlGsASuVduQiSmgjdFHhngfYTXmwSos=;
 b=owGbwMvMwMW4gT3Pk7swMZvxtFoSQ7YkS1jPoZ6sy3/cvx5KOM6j+sDpk0tmlEbW5kPv3CzuP
 LBlCDjSyWjMwsDIxSArpsiiU6+5bnqnfIrkykdnYQaxMoFMYeDiFICJ3FzOwbDvZ/P7VfkO1dJf
 r61gc7uvxv91x/+Hd5p5rN/3OCbxMdibzMjW1s8W1fF1u3iskOMg+4+CX58Ov1zheObEe8mXdXZ
 vK/ebhWg4n6xM6X+yQOzSvRiLHI8OYZ53aTNP1vFuVbrMLLep9dTBfbcvf5LYMm1jS6OBzA7lOZ
 9/BjVraz6SU4xj2yN7JKl7JlP1ri8/X/MsjZy1dU1opg0by8vsqdM1U+48DHjDHDtls7tLeXaIc
 71hcMBq/zfbTN0PTdExcZa1fnstybZ38amw6LSA2OPKwt9dhfoKH/k/ERYNiQxQzSuJ2rI/RtuE
 +70U/8pzaqka+m8jw+abh31z/B0TVnc7aGHzmh1Km305AA==
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0021.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:a::26) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DBAPR02MB6197:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9d026cec-6bbf-4bd7-95ad-3e7ee3dd8743
request-id: fa480726-0449-42a7-ebb6-08df55c6d95f
X-MS-Office365-Filtering-Correlation-Id: fa480726-0449-42a7-ebb6-08df55c6d95f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|22082099003|10067099003|261009223027099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|18002099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	9aEPs8X3DqcmQRV0CVWGokk0leiovYsjUTmuyLFLkYfc7k/Z/O0g9yOs7BtwVK6ApBJKjpzZBLNK+R7RcSHBZfovrDzHA/JR4P/05iKXHdYYTg0ySINKH6m0YJobrwv9sVHxFxv7D0DgFb7uIziY7sUCDjI4vU/ZLZ5HF0W6TwwvRKn2+s/gWc7q5oLAOJ5WWr1WHW409N7E9evdi9PUaOdmS9GY9oxaM8UO9+IcQhnNdZ/F6JbqGRjD78xWXTPczy7RkLkX+bSGD+xbeKWckVptUUm68CtvjVyfqfFVN9uHO+Ot5p3WtgvMAMFT7OjaMjEhMqn5JEYqY25R27WY6+YTbpxoex4imGK5mkP041z3MFCQW+y4H+7VClVZRDQs/xNsnxrBaP0j8PbfBHaYmP2q6UxY8vVeEoqhlADD1H9cTGsLhuh6+f93cG40dhG4mf2iyMo0Nt824WtiIP0hlYFj+dXKn+ok2fa8hgRBLOYRmOcyP1HhDvxVY5Th2fUaKB7UFBuSyRcUsVlKv8rApMegdqIxh/yxy/jNdGURexK+ebtPrwADKXf5M39S+bj7+ygG4KADHi3KYmy38iRXXvRkTqC6YF7LGBt9Q/D9O0lNKqggHcaj40nODSKl3UwECxgPwm/OwdhXmzb5JAPJ3B+3iJhWkbSIqT35Gzgm26s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(18002099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bEFPNUN0YTd0UGxKZDJOa0ZvTVYrckQwZHpscUpndWdrTE1CZnUvT1RjWlNs?=
 =?utf-8?B?d2NTaUNra2hJbExXU0E1bU40Smo1MFE2L20xZFJobGNwNU5LckJrd2UrMmRr?=
 =?utf-8?B?YlVPWk8zVUFmQzhEUkxyRFRzdzYxTGNocUNsbWlxYnd0S2FDa3BuS2ZaYnkv?=
 =?utf-8?B?UnZqZHFqUWtZTTlLSCtMZ2NVTGc4V0lNbTdlOXlsQTVNWFh3cnJhcmJGSFIv?=
 =?utf-8?B?UXFCNWFScXp3QTNUMXpLb2k5Y3lmTDFSbmRCSWE0VWkySkxQOFdIZXdKOGNJ?=
 =?utf-8?B?S0ZvQk5vTmlOWUY1NUFmLzdONXFqd0xBcitOQ1dDZlhxdk5HMVpYZ2NWZ0JM?=
 =?utf-8?B?UmtCM3BHVE9JNWMzSUUvWXNQS2NBVDB4MUgrdUdmN1RWcjVwbmpDV2ppZTh5?=
 =?utf-8?B?MDVwTHZRSTVjcjVTdlRXWk9uQ2xLa0k0S00yei9wM1RiNm43WTZEWlZLRlFG?=
 =?utf-8?B?SVVUVGE2Y3dSdDlxRmpCVm5xbjNENUpTdEVMVitLeW53d3IxdDgxUGZJZ29N?=
 =?utf-8?B?K1FlUjdqcGtLNWFySlV1MElBclhNMnMvMFFuRktXczAwODcvVGlpM05qNUg0?=
 =?utf-8?B?RjVRTndMWUxGU0hGb2d5MVFSTjlmekdNMkhTRjU0THBZL1EvUy9JT3FjQnd2?=
 =?utf-8?B?OEJuREFwOTR6ZVNqQWFlOVZkblZ2SmRZanVxYWZUSU1JVmVqZ1FFdUtzbnpa?=
 =?utf-8?B?VFhudWFWdVFaU0FTUXlvVUFpcStJZ0VENzJVWSs1b1daY1V4c0lvcDNtWlpx?=
 =?utf-8?B?M2lGNDNLdXlUZmNLdWE0eGVQU2N5TGEyb3NHdUtoVXVVVHRFa0pjTGVZSzY3?=
 =?utf-8?B?SFFUR1JWQUptTGZ4NVRHMC9NSjBibTI3RVUxYnMwRlB3eWxVVGhWTE5wVUlD?=
 =?utf-8?B?NEJZK1JTemJ6L2ZTWDRqbUVSU2w5YXc0WnJBdyt2U2x4b1lhT016UVhNbktF?=
 =?utf-8?B?VTVXc3RHS2FCYVZBakdxTE9wYlZScmxlQkNCc2d5dit4U1dEZlhoSkdlM2Zp?=
 =?utf-8?B?ekxpQW5ZU2ZCZDhqbjQ4T2pLc0NzUXVxMWFGUTArUndDYjJjMFVwODV6VFdQ?=
 =?utf-8?B?WVBnS2U3QUhLendjODM1aTJNd2FwSHpXcUt5Wk02N0RoYlpDTHV6WksydkRS?=
 =?utf-8?B?UGpBRVc1cVp6VmpQclhlRUtqeWJjWTRKSUF2MHNtTWJxOEdVbWtQcktSUGFZ?=
 =?utf-8?B?WkVGeWx2Y1p1cFc0RUxKRWRNUHo3L09vUUt5QXJXK2w4dnhQbG9xSkJ3NWF4?=
 =?utf-8?B?N0UvZ3NGSkRra1JrMFZjZ0txVjdVRmJMM1lmaEREdXU5OTFHTFlOcjVFbzZx?=
 =?utf-8?B?NExOc01RcU9hcDZibHBnaGVjN00yREJsRzVkMUlob3JmM3kwY1BZb3VxV3pD?=
 =?utf-8?B?YnY2VkU2Q1ZEQTl2aTdjT29vNkpENVUwNVAvaVlJb2Y3VzhhMWlZNUV1Qkwv?=
 =?utf-8?B?WXE5NzB6a0U2MjVUZUw4M0ZncVBRTVBvWjFDdGFsZU9CcG9jWmlHME1oZi9h?=
 =?utf-8?B?MlZWNXRzSmpVNUJYRDFQRjdjcmY0UlU5cUVuMno1eW92VHJuYW9wdVp4Smpp?=
 =?utf-8?B?WTdyY0pMWnNKWkVtR3dvam5NWWhlejE4dXhwMDVKc3g0b29oV2tIbFpnK3cx?=
 =?utf-8?B?UkxGdlE5WDhBRmpPZGt6WnB0b3hTcGlQcllyU001ZFIrOEcvaWRTQ1BrclNk?=
 =?utf-8?B?amk3ZXMzbkhqcTJwY21WQjdLZFdKeWxtYmdMSElDTjlaSXVIV0UyZ05NczZO?=
 =?utf-8?B?SHQ5bVhDMk5UeGp3M2NLbzVFTWRjVE5EUWxPdGlBK2xHUmhiZVB2a21CUHBr?=
 =?utf-8?B?cDNtU0l5dlc4dTBFc2MzVFlkaUNBRHM5L0N4VEdQa3dsa0JNT0tUbFBDR0M3?=
 =?utf-8?B?QmFycko5RXRIUHVmWVg0SDluM0ltNjd4YlUvdDdGOGUzaXhTZFJiQXkxZGll?=
 =?utf-8?B?SndVQ29TSll6UE1Xc3d5enA3R1Z0TTg3TDFpeGZrclV3ZTlsc1krQUtVelAy?=
 =?utf-8?B?M2VzN2ZMSFJTQkErQmliZkNvMEc1aDRPVFphRXo5YTNoaFdsdG1nd3ZvemxU?=
 =?utf-8?B?clVVYVdkYTNHeW5FcEx3aDdteHBHbFVDQnJXM3RlaDNWdUtOSmpFLzBKdzVU?=
 =?utf-8?B?ZnJvaXE5RkJwZHo4UDd2aCtMZFB5WTEvdTZXMEhNWVRGa0srcEs3SG5CQmEw?=
 =?utf-8?B?REZ6U3FGdy85eFphdVBZY3ZzRThFL1N1akoyQjRTM0g5RWkvUzhsOGsyR01E?=
 =?utf-8?B?Q1I0bUQwTld6N3FmTGZac2lodHoyMWxEK2xsWUFTcnZGaGJPTDhJaHdsQVBa?=
 =?utf-8?B?S0YwRzFOMXF0dkVQc2VnRXFKMWlkd3JvVkxINXZ6cmdGL3pHUFRUUT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa480726-0449-42a7-ebb6-08df55c6d95f
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:25.2687
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2x7m0HJ1rPNIYFSpIJhuA/uOPlUE43LMvl4aNVU/NloBsI1NH4sNA4h19EtNmlVAn0yZF3yNuz7uBkydTiWbrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR02MB6197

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
index 7a5467355a53..4e9a76bc1874 100644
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
 
@@ -464,10 +464,20 @@ cmu: clock-controller@10030000 {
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
@@ -503,20 +513,31 @@ gic: interrupt-controller@10481000 {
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
@@ -530,12 +551,30 @@ wakeup-interrupt-controller {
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
@@ -561,6 +600,15 @@ sysmmu_jpeg: sysmmu@11a60000 {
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
@@ -603,6 +651,15 @@ sysmmu_fimd0: sysmmu@11e20000 {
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
@@ -665,6 +722,15 @@ exynos_usbphy: usb-phy@125b0000 {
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
@@ -729,6 +795,15 @@ gpu: gpu@13000000 {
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
@@ -749,6 +824,15 @@ sysmmu_mfc: sysmmu@13620000 {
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
@@ -959,90 +1043,6 @@ pwm: pwm@139d0000 {
 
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

