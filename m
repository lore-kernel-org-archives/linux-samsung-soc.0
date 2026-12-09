Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801670;
	b=Wd1BGTvc8KRf+xumYTlgLdAkvMljXmUbDzLd/it12YNHNX8YdVkk2D1n/Rn37vr6BxEl
	 CaVlZaqzG0FX1hUvZAw7NEmEc7w0cvJimhiJiVCfFteksNFxskpdmqVGvLbcFqJ5WMhEB
	 wWXlx6Nr1/Tkk75w5vPXMEKZEJ1PT/fNcPYWVytkGhVmjF23+xhBhPQ3yuq4hWrpOnUn7
	 zQzb8UWZ2vzDn3f+04I4/C4ux+UT0KnzIN8WJIq410R7igj2ITgLmgAQsYPb5U9vKzo64
	 kUzVwvzieWPhCcUyJ7mCWxODkR0pSS63b8Uy1qnsSYT277kOWBWECzD2FCg9Ujdg8Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801670;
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
	bh=5q1BMXWeG8BDltP1OkRtE7GH7WPN+b8YsFcdIqPgzws=;
	b=mNxhYiQzE4sZTjWktSziPRM/axemnfC5u5z85xaf8khD51aoYfjVSycK1au/4xMPw+Fy
	 OzIFK1ulNzuPh4l1ajwl4WKAh1cefZvvjRBW7CNce2/1CRYHIGRLR8OVHPKzfY2YW1rlt
	 E+YdSITjveJQvevujVrTjVr6N3/sIB1WCftXmqPLDu2pOEt/La7SUrSAxbEdrngaLpATa
	 yNXoQ042dSBv0wxKy4dV76ziE+K62j6o2BoL0TDyRIMdeyC35PdhOmY/Xjy4Bp9QVPWU9
	 apyQ6PkSeENJ/2gsgZMxF3Uj8nU4XaROCDfvwKUaPjYswB9JRj2Nr34KZfvJSNfqJ4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b="B7BueOs/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.14
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010014.outbound.protection.outlook.com [52.101.69.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C426B606A33B;
	Wed,  9 Dec 2026 07:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C426B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=B7BueOs/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ob62kQNO554d6LJr5rsH7aAzzfGH6BnQ1GqYKpYTKB+1PK30sJps57saXqKJPPbfmTZd8Qaul1fywFcIMraZI2IRHfNqupohXwiNxMfPsb//JRXmQsEIZoWIrMMofF3Egh8q2lZnpFEZ0pCsrODVbHijeNWSqPgu+H9OtA7gIr/vF6a7QpmPXMTxSoJtZTnW/JzM9rDPMkzOftbgmlBrhROc/mSWvtQCMGQeNUJADvh4Rqk1uUSipsjGIpvfF23iy9FDP0Sh/5awPI2Q8gOru3rSnmLT/+EDwJXzfQpRwVCfsqcSrsraaejVmCzq8NOPInS634kMnN0ki8Nk9LJpww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5q1BMXWeG8BDltP1OkRtE7GH7WPN+b8YsFcdIqPgzws=;
 b=YMcYezghKyHNSss29LACJmYiFgqI8KQ5ohXQ4BIx03nSEZ1Xe46bO8aXnzba02WRLuW/i8MryQaqhbHB7E90fE6A5PaFezqTnNBpHTy6EXewa3QMWkrcfvzyQWXQvWY23EvMXips+S+TN9Eon7tV/3P/V4moopgWpnAfx6X4ETX+zCdXBDcVYeOJDZAfzcU8a+FUyJBZuyVOBlymdPa8gPlobP1YZY85jXafWCGfqMzdlhnszU7ldXyc2s3TDM1m7Le7NpiTP7DIE0R1GqfNB/MVpU1E0ZhEfS6R1QHjrXVjAWbtadvLC29xFRdPoTuBq0PrQu3h8SQZU624E2jTFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5q1BMXWeG8BDltP1OkRtE7GH7WPN+b8YsFcdIqPgzws=;
 b=B7BueOs/o1y5HMtUBUJm1aPJwW55uqEa8yjtCefm9AlDD/chLvj7jOxJfNHV7t5WUos/ElLgI/U4+bND/sEJlTOg7gm/RSJOALcUmIjxxSHyuhDfADRGs6Z6p4105ih6UsESwX4rtbTAduLt7lNfs9IqM/HTYqZzFRlskG8X6rU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DU0PR02MB8764.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:26 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:26 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:09 +0100
Subject: [PATCH v2 06/22] ARM: dts: samsung: exynos3250-pinctrl: align
 multiline properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-6-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1719; i=henrik@grimler.se;
 h=from:subject:message-id; bh=8MvBXR9I5lkyU36Tzk/JO8ZiVUM8CzcMu5wwUgH6KrA=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRYmKs1Uj33qkmNz8ImjzWo4D1fCv9uNTz4F
 xot6aM07D2JATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEWAAKCRCwB25JC3Fh
 a8NaB/9DR/kUBVxxXa9wWoezVRmgrwhme4HyIACFaLsfDPxTUUuUff7s9QBPYVDLYvGO4+/+Q+q
 T6ArS6JO6C3xNga6B6TjT+Xa6+qMKuguZF2lcKa89mvb3YJoRX+Nfg77fjoa6HpmnH3ONT9Q8dV
 WLN85pM8JaHBp12nL2gRfXT/3Qf0Uv4/m1Jic2X+cjLylpMfSbdUT3tM6H9LC+jhAGznGMfJh5G
 l2QIOtwohZMuC2lYw/z+3OIwpvYG4iWMTFY64VrNwSAo5FrlLJFMir75qJGHtROT1PkvINip1f+
 j79zIsIKxKlrRYaoVDQ0aWKwR/CdQr/pEk34Q4V7rOgc/Jkc
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0061.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:8::21) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DU0PR02MB8764:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7a4d178d-ee9a-4399-8ecb-c33670c71f93
request-id: 9208538c-6bd7-4d24-fe3e-08df55c6da3d
X-MS-Office365-Filtering-Correlation-Id: 9208538c-6bd7-4d24-fe3e-08df55c6da3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|56012099006|11063799006|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	293S2LkufL2GNO8DFgK00iJut8IA75R1tVqqdMl7TenDrurm1cIU77CilGLBHNiL8vRHqVEtWvbMh6z7y6ApANVlHnqxDlJHU0va/g6fdE8dd3T8fCSpzUwoJ0UPQqLophhoMGmI/MSWMxmaL2r4QQ6Qvfrd1dqP/bSoWBuVCPliYyRIeAkM2PHFdkIOjylJDmjwynB2v/q++loeqXqd0ffcfvUAkBATgVqrnEwrhooxk4q7JN0osj7spVFIOtvVnczEq672N+WGs3KwjoaiqWA3Rv2n/EcUaXhOFEUvivsSDxQ8zzluOxgGPoT4rRZdB2ZlZb9e6vhi+jErcBiyv+zZ0hMD7AlLjS3Rh2/7lobSFZ4WTD9XOMbnKoauRVD2ClNQijVbZ4SPGMD2AKWuwJ1oXTB6MQ0K46+MVldcV21UHmpll8oo2J8XKOtqz4mU8m22NgIXMrzrlepRNWNxxUYu2gkPVC0vn0BSaaU+szxLTDCFhFHSjfTjhDXoK0QlIcg4pjB9gG4icsCNNrlJetJi1Qev+wBCcoO0xN6wM9gMJkhshGcdeeXpG4LWz5Qh3yqMHwTC+H8H2apRmUIPLKZVLvT8ahaOZo6m+oMNDSQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Zkhacm5jWWc2WjRKdVhOQ3hROTUwVUdCR29xZlNHLzZ4bGZKYTVKUUFVVVFL?=
 =?utf-8?B?NE1kVjBURXdzclphZW9leG9HazFZaXVpK1FYdURYVytZZGlINHV3Q0ZqTVJw?=
 =?utf-8?B?ckNLbC9oQ0JjU2FIRGhQQlN0MDZxaFdVS2tWN1QzYUFmUU11ckE1RXQyYkVi?=
 =?utf-8?B?VnFvWStUWWJ2dFF1QUt6S1d6R2pIQS82N3NIWVByV0VKOHV4UmRqZnZlWGFB?=
 =?utf-8?B?elp5TFhEdEdUTXBJeTJyaEIxRTdzRHNWOXd5MWQya1VGZDJmbjhYZkdpaXdw?=
 =?utf-8?B?SDQrRFdaMUpEeCtiVEZ6cUdMU0tZWU4ySjBZYjRVdEpvTDJPS1lHb1FBTGl3?=
 =?utf-8?B?WGR1M21ZTjZoSVBVMmhWdTZwZHdia08yd1JqKytGNmJtaVBxaTRobjR4ZDVK?=
 =?utf-8?B?Sk5yY2F2QkFvbGxKMkd2TlRwZVNtbUFWN2xwSzkvOVBteXNZbWxBZFFVVERs?=
 =?utf-8?B?TGc4UTd6U1haWWhHRWhORkFmbHd6QXB3OVlpOWZPOTdyeGhHWmdFdDNHY2I5?=
 =?utf-8?B?ckc4WjkvRGVOdlpJMTBlZ1JhWWlWYXNQZExDaTc4dVViM0w3bzcvUFN1TjFW?=
 =?utf-8?B?R21SMC82Z1o3OHc1eEtxdm0wbU1CaENWWHJzaXRiMUlCc2llWEZ4TmxOTnRU?=
 =?utf-8?B?WDFNVUFBSlhHelhzb3hDSmJ3bkRSc3lOR3ZRWHkyOU41RGVvaUhTWnVJY3VO?=
 =?utf-8?B?UkxyRWJjTnRXTUl3M091dFRsL1d2ZzJhcnp0MTVaQW9xVU9aczBHVUdxNEpW?=
 =?utf-8?B?aTNUY042T09MSXlUK1RRRUx4L1pMYzk4cUhGYVV4cU9rM0ZXL0JYY0ZLY3BY?=
 =?utf-8?B?d3NwYlVjU2FidkxhTFhXMEJ1SHJwNWxWTC9SSVcxNkxDWVM0NU56YXZ1MlA0?=
 =?utf-8?B?OE5Ia3gzUmYwaGx5d0REc0h6ejNsbDdac2RKcjdtSTVvVVNGZDYrTy9Hd3Ja?=
 =?utf-8?B?RUJVNFlYV1loeXJXMldEbWo2S05CZUpKSE82ZW5Kcmg2SDM4RzhDejJuNjcr?=
 =?utf-8?B?ams3OE1XNlNXaUtGdmJmWWlCNnkrS3ZqVjhMU2xUKzQ5Mit5djlPWDdUdXl0?=
 =?utf-8?B?Q0greDV0dE1qOGhUTTJ4QlB0TjcwUmYwMzRuQ2g3SStEWTBjWnR0aFM3UnVO?=
 =?utf-8?B?MStWVzlCTUtuWUtoV0pHZnV6d21LY0pZV09FTkJXYm5Ra0RTZWh6L2NOSGZw?=
 =?utf-8?B?UEthZVFpd3pkS09BSGNTM3QzSWZXTmhrcXM2QTMvZUpKak94a1hxejNPbmF2?=
 =?utf-8?B?clp0Ny9nS0JMcGZpREVXdVYrOUxqYzBIbGtlV1Zmc0NXdk9PZmVkY1FKNHlw?=
 =?utf-8?B?R3c3U2lCclNNWVRGM01qUnFTVk0yMFZWQ0dsSmYwNFpUSUxUZ3YyMkliOXJ5?=
 =?utf-8?B?S2NOV3N3UGFTZlVNaGtjKzlTUGVoR0VSMjlIcnBVYkpEZFdqSU96dkZBTjJz?=
 =?utf-8?B?NEVGRzVOaFF2NERMelNPZy9hQTFPVGV0eE9xRnloU1V5MVRneVBISnBQUUJu?=
 =?utf-8?B?bnNjVk9vaFJWbC9ZRjVWSXFSdEcrdHBKMzFQbmdNVFFWQTJCVWFabXF4Vk5O?=
 =?utf-8?B?cDhwOUhqUk9KMHBTTGIvb2NtNWhJSHBZQ0NuQTg5VkgrOWFNb1hUSnZnSlJu?=
 =?utf-8?B?SSt3Z2o1TUJhUnlSOUxuN0hKbFNrZGRMN1REUC9reUVYNUlIMWEyYlFvS0hs?=
 =?utf-8?B?S09WRldhcU40VU9PeXpibklDQmJzRU5hT0NQa1d5VXkxTTErelBJYmVhUExr?=
 =?utf-8?B?bDEvTCtid2tBdjNPOHdnQzdML0xuSGpLNmQ1WjdUbk41OWJqbytpWndIQ0Vv?=
 =?utf-8?B?UUl4Z1BpY2VVcG1ZNHdCMWV2UWMvdHJFeDUxSjZOS2hFQk5jcWxLMEZzR0hL?=
 =?utf-8?B?SFliY21xZ3p4N09Jd3IzY3ExYUpaSmcvNFFWY3FhdEtCUVNkajRGTDF1WEp2?=
 =?utf-8?B?ZS9qK0xYQlRSNFJHM1JCMEc2cTdkNE05YktQQjBOc29ieXF3NUJQMXhLZXlX?=
 =?utf-8?B?RzZyTWxtaEZaV0ZJT1lLYU1zU2lSbjk2YnFzVHJsekl4UkFYUFE0VHZ2cmdy?=
 =?utf-8?B?L3RXVlJVMG5KUjRqRjVGbnA5S09PT253MjkrWmIrZkxVZVdzT0QwVFhSN1d1?=
 =?utf-8?B?bzJ1SVhVWHBwdTJtZUhiQTdYWitWWXhmUzRqd283YzhOV1pNR0NFdW5qb2Rt?=
 =?utf-8?B?ZTNRTFJBZDJ3R2pWMzNlNVhsY1NoSzNtVTlFcFJld2NpRjhUaVV5akEySVpo?=
 =?utf-8?B?MThaSWUyWDRzK0p2TXN1dnU5bTI2dDUwNDVmTVdxWS9FNkRRbE50b3JpenZB?=
 =?utf-8?B?TVI0RDZyZFF0blAxamVuTlZhWDFLVHVLMTJ3NXRZZDFoSkl3RHpoQT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9208538c-6bd7-4d24-fe3e-08df55c6da3d
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:26.5630
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y8AH1+0OklgtF9lClsKCMklVhT6jk5cOeaF2Zvi86YohsYSMa8scK/bs+yb4D0QypVUSa4dbRHtQI3PAN59pvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR02MB8764

Align the samsung-pins properties to the first ". The properties were
fixed with the help of dtfmt: https://codeberg.org/whame/dtfmt

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi b/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi
index 07828551d4b3..3786e0b60afd 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi
@@ -162,7 +162,7 @@ i2c5_bus: i2c5-bus-pins {
 
 	i2s2_bus: i2s2-bus-pins {
 		samsung,pins = "gpc1-0", "gpc1-1", "gpc1-2", "gpc1-3",
-				"gpc1-4";
+			       "gpc1-4";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
@@ -170,7 +170,7 @@ i2s2_bus: i2s2-bus-pins {
 
 	pcm2_bus: pcm2-bus-pins {
 		samsung,pins = "gpc1-0", "gpc1-1", "gpc1-2", "gpc1-3",
-				"gpc1-4";
+			       "gpc1-4";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
@@ -499,8 +499,8 @@ sd2_bus4: sd2-bus-width4-pins {
 
 	cam_port_b_io: cam-port-b-io-pins {
 		samsung,pins = "gpm0-0", "gpm0-1", "gpm0-2", "gpm0-3",
-				"gpm0-4", "gpm0-5", "gpm0-6", "gpm0-7",
-				"gpm1-0", "gpm1-1", "gpm2-0", "gpm2-1";
+			       "gpm0-4", "gpm0-5", "gpm0-6", "gpm0-7",
+			       "gpm1-0", "gpm1-1", "gpm2-0", "gpm2-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;

-- 
2.43.0

