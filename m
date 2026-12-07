Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632689;
	b=lIrTafgTYYkDjpqFeGIbAQ/p0bsDMo5cdGLOhJOYQ/GIkLNY2ArrXa8YYOD8SSVuhbaW
	 FvfzpPsHj9G5PdGoRn45ahs9slGW7c6kP7WSYCbqi5z6Bij+r7xFcRSLC5GoaFaDQtHbB
	 5ZpKqeuZ0TdwQvQ3dthWxNWeIip3/u2F4QdmYLNIWk/hhFK8ijVB1bJPaDR4h4lcY3ct/
	 +/138c2CJWeBGJIuVF8CPcvGO8n7Vm3R5RCy1hiFW3nndQHOtilF6aqh0Q/wnjAbw05kG
	 gjFQWDyZY9uv3WIzkBI1A+yCREyIqCqD37Q7lrrcwlMaLT/ZprK1BHGhmtJqLNmzpbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632689;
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
	bh=YeHXp6C1Mh1aUtoseP9/LNsPbofai88f1pR2aNpm9DE=;
	b=pygmKYLpxS8agMzmdLwf+SFVzZO2ZNXw8IC5LOXKHEa/wJhqUkCCt7X/SX5093IO7kA+
	 zLi0EnJQ9Tm6EHt9gjf7RobwxYzyXz74k7o4CzbjYF3/fbRJxjj7pPYiPemE6RyhnbACp
	 TLaC1Zxso5Jsj5YC4pdUbykXSuLtYMPJJcJ882NgpbitAW+4lH+i99hYE2suLxb2QPcFV
	 urFMxxAYhevjrSKZgi4msYaoXuRypJw+D6uvZUJfllNCWiIEja5L9flQ2uF64It3ozqOi
	 NBmQkYCsjxTPU0lN+iMFrcN7yuk/z6mWu6fNV8tuebJ+4a6Q9TcjWWVjql4HtrFMmdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=OC07Abol;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.70
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011070.outbound.protection.outlook.com [40.107.130.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B645606A682;
	Mon,  7 Dec 2026 08:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B645606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=OC07Abol
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K1/YBltS0bpnPT10p2hjewZh3BUBODv3j/GRg0ODvg5SPuvDP0q1CdwdDdGJqcytyEwBOdELhtpyEZMEZJuy8PTK/QOJcusa04u9p/c2YM8K8qPsyafYcco8htjMVsI0XRm4Px4sLHX43cxKhxyU3mR7MiOpq1Cg2mG4oIOnDv1NSe5bgCAHxLcN1MYnsiOgnv3z0Eul/EV5S877rkkiPhEw50iPe48IZJyGVSrSYUKz8oi8uwh4XJ5UfxEqyw5JXF4JBUUxvZ8iYlrpsY2g2E3Hfm09OHmLAWLk+dGxxcTpRkz0Ur5tvPTuia0yb0iPtkGxUMyAsQVwb9QsmLz/Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YeHXp6C1Mh1aUtoseP9/LNsPbofai88f1pR2aNpm9DE=;
 b=U0ljXXQO3eWVMyb7OQQ6mngVuX9EsHIQ1MR65XFLeL2licmXecUxTITdSBktnsuqxpYovgokCyaC5qg6P3FKNA9i0IxBYi4AKrF9PeAaVH/S9+KaXq0cRUty/fTIpquMxnp/DXLMX/ZGhZ24Jjt8yBFZHW6ZCLzLfNvo5N7WU3bxbQmdU5OPKkl9sixPq1E92s7j+Mt/WLA5+/QThwuJT/1ifT5InqhZwc5OydoRAVuLGJtiSGoLYqUmPxnj3p9qzLiFSTIDnAjlSZWEv5qK8M17v8t69G1saF2kdJ9z4D+Pp4ZIW71Y1i0/Pd1u5JPFmrgesVM97HA7P/T7bX/KUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YeHXp6C1Mh1aUtoseP9/LNsPbofai88f1pR2aNpm9DE=;
 b=OC07AbolkaiXkRJ2crjAcysJDuVuofxBKoACM3hql2AkaQKky/MJB8Q7KfqqFAjWO/NC5ZMYTqnCZ1I5xPjHJBIlLCGJ0ftIxUR3YCZNC1m/yWc5jX4k8FQbWUl7/KyY7OgRTnB0DpzR9qa+tquedNcgPU5FtcoINrO9qv+OAoI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by GV1PR02MB10962.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:38:01 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:01 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:20 +0100
Subject: [PATCH 07/22] ARM: dts: samsung: exynos3250-pinctrl: sort all
 nodes alphabetically
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-7-d703c6e16ec3@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=13546; i=henrik@grimler.se;
 h=from:subject:message-id; bh=DhNljPr4K7BaSmSl5RRzBUMIacBwZuwo2AoEZ6Gq0GU=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnAlEevXSiQJUKeGVvGOYtTICdEexV0wwXUZU
 zXV7XE3DkCJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwJQAKCRCwB25JC3Fh
 awbvCACdPrPbXXrExWCQ+ztwDah2jc1x87q6IuDX01x4UfbBU6/h4HfIsMbMn9Nz9RRnKBkz4W7
 DZtwsv5gPk3lpZKwsnXBb/mIy93iTVjmKg0VBQBmmsZmtK19fdWMMBwQDSZQcS3J+VvDnAJ3Tuc
 3P9mwESFfNlanLC2ZacDIFTSkWFyGBAMp2RN1ENHXTqNtNLRRhk8d2OHM0oYYxAmWUJYJkNFyQ5
 VFrUIIhoKGvEXMN/7tciFMWYnHQCDIHgPuEqtiTWyPDekeS6p/dfZ/nwAX1dcYW5x3twcWwLbCO
 pVFHDGycdUfTZFbWeMC4IGqKc//fzQrqIokw+kw+wcVqfaAw
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GVX0EPF000982F0.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::1a9) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|GV1PR02MB10962:EE_
X-MS-PublicTrafficType: Email
client-request-id: cc1f60e3-f647-4f6f-a9e1-196b0804d021
request-id: 0b0cb439-af37-44cf-109f-08df543d66c7
X-MS-Office365-Filtering-Correlation-Id: 0b0cb439-af37-44cf-109f-08df543d66c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|7416014|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	z0+CiuXhAyimsqSYZnbJpHHd8xHHZ7f9bFZiGLHfnhnIAk4rrRVFR7h5tQ5e79hh4Am97V+61+GFjjkutDwFITWu6VoSGqzh9N/ojPWl4KBAwwjXgCpemaOqKsWNreYfrUNcqwEPgsOHf6cgEn6mWqIPiGgSFuZoO6xjOpSAKfKyhuH5MRGC7IA95TvmsqHEEcZg6QE2/8ES/jPw40xEXXXac2IbWGIuYyWTifUhXwp3PI1UJqeTlzeBooDApUSnJZLM/z/3/2lmHdUuIHzIoCKPhLQkt0y6e7ukZc5uAKw4pUJBi8t3QHkVIQHsJwNtwTErCmY8ae4xEiKoUaOmn+IY1tfklCi7mjDGu5dpzZ3zMJDYQfR/EKqfRB7dhszQ99LKhKACO/5e6n/CVBBz23rD8/XTJyw1GA91NMWesv52ZWVddEo1alCR8iv64/FLKihb12jnrYhZCnWVBNhffd0F+f9Rhm3Axsumx6LUBoODvXnjsnYuOuQauCgbyC3poPdO9G1S6pTA215OiaBRA4yZSK5XwS79bgngGY+I3uSzA8qj59jxqU3LjwT1ers0QXczxaRQYkn2teVtSfYNJEu0IYoFZArMDlMKvdgMukuP7nHvS/inHDyezaEp87X1NB7TzYZefyj4xAVGncMcYQuWd5FLDOtVyqSSuMQDCAQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bE0rOXRuUGhieXhRcDNFMW5HWjBtT2sxeHlXRmUraFhuVVVmcDhrUCtHSGdS?=
 =?utf-8?B?TkhFbVlKT3pEWXYyMWNvNDhvblFta2JOYUNmME1sWUhDOW8wN1d6WnZjdjMr?=
 =?utf-8?B?LzJGY002SE96TWNBM1lLbERNbjh6RkNWKzBEd0tTTlcwem5ERUFNaE95VHNi?=
 =?utf-8?B?K0phWFdESmxoOEJ2VVVQMGlSQ0o1SGp4bDM5MmlCMGk0Y2g4eHpnQ1NvZHZI?=
 =?utf-8?B?VldsVXBZQVpVU1JIWlZKb04zdXFRdTdSazRXcGFUNm1RMU5reGZJMHF5bCsz?=
 =?utf-8?B?WjJTSm5mY1pBVFJka1FxZmFWK0R4M1BhdGYzalVGc2Ewb20zc0R5RmpmMDFT?=
 =?utf-8?B?QmZqaVZBcmk4NkxTZzBhMHM5V1lPZHRnTmh3YVB5cmFaZWNrQTFLVFpla3lx?=
 =?utf-8?B?M1ZqSmNlRUNGOVhPTS94ZGJUazF0U0luWXhLTlpmYWY3Q1BpM1k1cjV6RDUv?=
 =?utf-8?B?aGpCR0tNYmc0bEZIWHQ2YkFoWG8yZVdFOW9HSUE3L2c5T2FMZG5Rb3RyRk0z?=
 =?utf-8?B?NENoSW1TWWxGU2tVa0phYm5IU0crQ3JUM0hON1daUVRDTVVYcEdmNU9YUXo4?=
 =?utf-8?B?ZFQ4TlhPUnp5UkwrQ2RRalVpQVN1eGFEaDNja01ycDI2eGRUSXUyYkVlUmh3?=
 =?utf-8?B?ZkFDYWRGU2s4TkVRUVpiKzBNNnEvelNEQU4rWGRGcE9DWmhCL3RET2QwQVJi?=
 =?utf-8?B?QmdNV2E0Z0prc1FrTjBoQy81QXNvWFo1SzNsK2lhczVYWVlaVEVvNmoxTjB3?=
 =?utf-8?B?NnQza2FVanNDV1RlcjZNKytoemlmUWdrYjF1eURpWUI5UC9CdktlU3hrWmcy?=
 =?utf-8?B?VHdnTGtpQ2lJaWluUnVTbktHdnVwckVJV0tCS01kdld1bVlMdjk1bHJ2NGNQ?=
 =?utf-8?B?NEFWMHV4ZzFkdUs2YXhKaHNHVm43ck0yS1hPSEY0dURJQ1JmOUVFcDZOb01O?=
 =?utf-8?B?NmxUMm1kRCtOOVlSWWxOQWpEVWxJdk5Yc1oyLzBWdWp2YklsMVFTeXJSUHVS?=
 =?utf-8?B?bm9qTzJBSlp0Y3NlNDMzS1p6NlVsR21hcDdmeGMyWjhmSmZXcmpYRHVhRy94?=
 =?utf-8?B?cFpEbnBSdlVOZVVyTU1kcnh3WVowWUwxSjJXWUh0ZmR4ZU93cWlGR1gxMFR4?=
 =?utf-8?B?b0NSQjFMZkRQNnJYc2QraGlvd2N4ZW43cjU2MW96K01XL2VTZDlMU1BXUjhZ?=
 =?utf-8?B?eEs0MWxDamtYR2JibkUyMDZmSFdQTGhLVTdSMFZWYXBNMGo5NkZHcEhhV1Rv?=
 =?utf-8?B?VFdza1VrRk5yQTJlSUV1M0N6NU4ydWFyTE8ycWFEU3NrNHZ5RGpYUTNrWk1z?=
 =?utf-8?B?bm1xaDhPemViQ0I2dDJDUzYzQnhxWEdKSEw4Q1FWQUZTYXk1cHU4Rzl2WUhL?=
 =?utf-8?B?Szc5V3M1blhsNEYreE05TXUvVWNVOXBLMVpjUVJXZ05vb2xSM0xyNnFkZG1J?=
 =?utf-8?B?NE91SllHK0xiRk1LMitseWxnQTBoRjkvdG9JRTJHbWFJZURQUmFRYkNBVmRz?=
 =?utf-8?B?b1JSWC9zQXRCb0I3TlhDSnlmbnRybTdUSWhvNS83RERoY1hTVDBjRFUwNjh3?=
 =?utf-8?B?eXg3RGIxVXdXT052SUcvamVYYW9GR2VkbFE1SzU4cWJEVUFZL2xzTUtZS2Nz?=
 =?utf-8?B?TUJSVHJpZE5oUXR5NDRPU3RUNWhvbDUvTVhWWmpVdno3ckdLN2c0RXRYeW1H?=
 =?utf-8?B?ODRiWElXUUF1dVVsN0EvTWF1UnEyblFRVWdwZVM1YWdBZGN5bHJ6TDhtTCtP?=
 =?utf-8?B?Sk9IN2REV3lSdFRMR3BlS3QzcHFWcWxhMGZWdEJCekZmcmpSV1h5U3RSYXNJ?=
 =?utf-8?B?WVJ6eEJpOTQ5OTZaUFJOOHVjUzRLUXEwZWxvWHB5Z0JVT0VLRTlJeVFGVUFq?=
 =?utf-8?B?ODF1Zjg1S2hCZjR3bVJVU1dzdlBrWm9IczM4bEw2N2I5b1BWRlN4YUpRRkdU?=
 =?utf-8?B?MVE5NUFBSWJueFVQbkdRelUxN2k1M0k4bW1jcHQ3ZzJMbGxSQzAwSnoyczU1?=
 =?utf-8?B?OGUvMXg0eDBFeUxUdS9HbUZwQmNlR084MkRKVnF0MGhvR3BSVnlQenFLbEVo?=
 =?utf-8?B?U2ZpcW1PWldyYVd5d2lPZ0pPYjFEYWVFTU1jc3pYOGZ5OSs1bE4xTUlQd0FQ?=
 =?utf-8?B?UVR5MG5UbEIxbVhXQkl4VFNxM0pTMVU5ZUkvUUtZZ3NjVllDSk91OEMySGNO?=
 =?utf-8?B?NHZQb2wzZEtaWTQ2QXduLzZaMllxOXhJZ0s1SFBnSHFTSGV3OW95c1BnYmRj?=
 =?utf-8?B?QmdtUENWWS80WHd3ZDRvZWNnaEI4MUFRMUxZL2xWdnJTR3VsUUtBRm94WEIy?=
 =?utf-8?B?SDQrei9sZXhBaG5jQWVVTGMwbStuUXhEVlVKQjlKeUhwNUJJSWw4Zz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b0cb439-af37-44cf-109f-08df543d66c7
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:00.6613
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jcuI/ziqXn2h8UAhWChVTgwmrEwo+xJ3130jtVb84IUlwQqomMJVaxanADabOw2YOa5RkiDeyE8/Lv7Uw2ohmQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR02MB10962

To make the dtsi easier to follow. Fixes warnings from dt-check-style
when run in strict mode like:

  samsung/exynos3250-pinctrl.dtsi:235: [child-name-order] child node 'i2c1-bus-pins' out of name order
  samsung/exynos3250-pinctrl.dtsi:395: [child-name-order] child node 'sd0-cd-pins' out of name order

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi | 268 +++++++++++-----------
 1 file changed, 134 insertions(+), 134 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi b/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi
index 3786e0b60afd..1e5517125d02 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi
@@ -83,31 +83,17 @@ gpd1: gpd1-gpio-bank {
 		#interrupt-cells = <2>;
 	};
 
-	uart0_data: uart0-data-pins {
-		samsung,pins = "gpa0-0", "gpa0-1";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
-	uart0_fctl: uart0-fctl-pins {
-		samsung,pins = "gpa0-2", "gpa0-3";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
-	uart1_data: uart1-data-pins {
-		samsung,pins = "gpa0-4", "gpa0-5";
+	i2c0_bus: i2c0-bus-pins {
+		samsung,pins = "gpd1-0", "gpd1-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	uart1_fctl: uart1-fctl-pins {
-		samsung,pins = "gpa0-6", "gpa0-7";
+	i2c1_bus: i2c1-bus-pins {
+		samsung,pins = "gpd1-2", "gpd1-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
@@ -118,13 +104,6 @@ i2c2_bus: i2c2-bus-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	uart2_data: uart2-data-pins {
-		samsung,pins = "gpa1-0", "gpa1-1";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
 	i2c3_bus: i2c3-bus-pins {
 		samsung,pins = "gpa1-2", "gpa1-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
@@ -132,29 +111,29 @@ i2c3_bus: i2c3-bus-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	spi0_bus: spi0-bus-pins {
-		samsung,pins = "gpb-0", "gpb-2", "gpb-3";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+	i2c4_bus: i2c4-bus-pins {
+		samsung,pins = "gpb-0", "gpb-1";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	i2c4_bus: i2c4-bus-pins {
-		samsung,pins = "gpb-0", "gpb-1";
+	i2c5_bus: i2c5-bus-pins {
+		samsung,pins = "gpb-2", "gpb-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	spi1_bus: spi1-bus-pins {
-		samsung,pins = "gpb-4", "gpb-6", "gpb-7";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+	i2c6_bus: i2c6-bus-pins {
+		samsung,pins = "gpc1-3", "gpc1-4";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_4>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	i2c5_bus: i2c5-bus-pins {
-		samsung,pins = "gpb-2", "gpb-3";
+	i2c7_bus: i2c7-bus-pins {
+		samsung,pins = "gpd0-2", "gpd0-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
@@ -168,18 +147,18 @@ i2s2_bus: i2s2-bus-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	pcm2_bus: pcm2-bus-pins {
-		samsung,pins = "gpc1-0", "gpc1-1", "gpc1-2", "gpc1-3",
-			       "gpc1-4";
+	mipi0_clk: mipi0-clk-pins {
+		samsung,pins = "gpd1-0", "gpd1-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	i2c6_bus: i2c6-bus-pins {
-		samsung,pins = "gpc1-3", "gpc1-4";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_4>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+	pcm2_bus: pcm2-bus-pins {
+		samsung,pins = "gpc1-0", "gpc1-1", "gpc1-2", "gpc1-3",
+			       "gpc1-4";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
@@ -197,13 +176,6 @@ pwm1_out: pwm1-out-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	i2c7_bus: i2c7-bus-pins {
-		samsung,pins = "gpd0-2", "gpd0-3";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
 	pwm2_out: pwm2-out-pins {
 		samsung,pins = "gpd0-2";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
@@ -218,29 +190,101 @@ pwm3_out: pwm3-out-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	i2c0_bus: i2c0-bus-pins {
-		samsung,pins = "gpd1-0", "gpd1-1";
+	spi0_bus: spi0-bus-pins {
+		samsung,pins = "gpb-0", "gpb-2", "gpb-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	mipi0_clk: mipi0-clk-pins {
-		samsung,pins = "gpd1-0", "gpd1-1";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
+	spi1_bus: spi1-bus-pins {
+		samsung,pins = "gpb-4", "gpb-6", "gpb-7";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	uart0_data: uart0-data-pins {
+		samsung,pins = "gpa0-0", "gpa0-1";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	i2c1_bus: i2c1-bus-pins {
-		samsung,pins = "gpd1-2", "gpd1-3";
+	uart0_fctl: uart0-fctl-pins {
+		samsung,pins = "gpa0-2", "gpa0-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	uart1_data: uart1-data-pins {
+		samsung,pins = "gpa0-4", "gpa0-5";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	uart1_fctl: uart1-fctl-pins {
+		samsung,pins = "gpa0-6", "gpa0-7";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	uart2_data: uart2-data-pins {
+		samsung,pins = "gpa1-0", "gpa1-1";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 };
 
 &pinctrl_1 {
+	cam_port_b_clk_active: cam-port-b-clk-active-pins {
+		samsung,pins = "gpm2-2";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
+	};
+
+	cam_port_b_clk_idle: cam-port-b-clk-idle-pins {
+		samsung,pins = "gpm2-2";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_INPUT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	cam_port_b_io: cam-port-b-io-pins {
+		samsung,pins = "gpm0-0", "gpm0-1", "gpm0-2", "gpm0-3",
+			       "gpm0-4", "gpm0-5", "gpm0-6", "gpm0-7",
+			       "gpm1-0", "gpm1-1", "gpm2-0", "gpm2-1";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	fimc_is_i2c0: fimc-is-i2c0-pins {
+		samsung,pins = "gpm4-0", "gpm4-1";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	fimc_is_i2c1: fimc-is-i2c1-pins {
+		samsung,pins = "gpm4-2", "gpm4-3";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	fimc_is_uart: fimc-is-uart-pins {
+		samsung,pins = "gpm3-5", "gpm3-7";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
 	gpe0: gpe0-gpio-bank {
 		gpio-controller;
 		#gpio-cells = <2>;
@@ -378,34 +422,6 @@ gpx3: gpx3-gpio-bank {
 		#interrupt-cells = <2>;
 	};
 
-	sd0_clk: sd0-clk-pins {
-		samsung,pins = "gpk0-0";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
-	};
-
-	sd0_cmd: sd0-cmd-pins {
-		samsung,pins = "gpk0-1";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
-	};
-
-	sd0_cd: sd0-cd-pins {
-		samsung,pins = "gpk0-2";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
-	};
-
-	sd0_rdqs: sd0-rdqs-pins {
-		samsung,pins = "gpk0-7";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
-	};
-
 	sd0_bus1: sd0-bus-width1-pins {
 		samsung,pins = "gpk0-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
@@ -427,24 +443,31 @@ sd0_bus8: sd0-bus-width8-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	sd1_clk: sd1-clk-pins {
-		samsung,pins = "gpk1-0";
+	sd0_cd: sd0-cd-pins {
+		samsung,pins = "gpk0-2";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
+	};
+
+	sd0_clk: sd0-clk-pins {
+		samsung,pins = "gpk0-0";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	sd1_cmd: sd1-cmd-pins {
-		samsung,pins = "gpk1-1";
+	sd0_cmd: sd0-cmd-pins {
+		samsung,pins = "gpk0-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	sd1_cd: sd1-cd-pins {
-		samsung,pins = "gpk1-2";
+	sd0_rdqs: sd0-rdqs-pins {
+		samsung,pins = "gpk0-7";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
@@ -462,24 +485,24 @@ sd1_bus4: sd1-bus-width4-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	sd2_clk: sd2-clk-pins {
-		samsung,pins = "gpk2-0";
+	sd1_cd: sd1-cd-pins {
+		samsung,pins = "gpk1-2";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	sd2_cmd: sd2-cmd-pins {
-		samsung,pins = "gpk2-1";
+	sd1_clk: sd1-clk-pins {
+		samsung,pins = "gpk1-0";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	sd2_cd: sd2-cd-pins {
-		samsung,pins = "gpk2-2";
+	sd1_cmd: sd1-cmd-pins {
+		samsung,pins = "gpk1-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
@@ -497,47 +520,24 @@ sd2_bus4: sd2-bus-width4-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	cam_port_b_io: cam-port-b-io-pins {
-		samsung,pins = "gpm0-0", "gpm0-1", "gpm0-2", "gpm0-3",
-			       "gpm0-4", "gpm0-5", "gpm0-6", "gpm0-7",
-			       "gpm1-0", "gpm1-1", "gpm2-0", "gpm2-1";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
+	sd2_cd: sd2-cd-pins {
+		samsung,pins = "gpk2-2";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
-	cam_port_b_clk_active: cam-port-b-clk-active-pins {
-		samsung,pins = "gpm2-2";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	cam_port_b_clk_idle: cam-port-b-clk-idle-pins {
-		samsung,pins = "gpm2-2";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_INPUT>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
-	fimc_is_i2c0: fimc-is-i2c0-pins {
-		samsung,pins = "gpm4-0", "gpm4-1";
+	sd2_clk: sd2-clk-pins {
+		samsung,pins = "gpk2-0";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	fimc_is_i2c1: fimc-is-i2c1-pins {
-		samsung,pins = "gpm4-2", "gpm4-3";
+	sd2_cmd: sd2-cmd-pins {
+		samsung,pins = "gpk2-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
-	fimc_is_uart: fimc-is-uart-pins {
-		samsung,pins = "gpm3-5", "gpm3-7";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 };

-- 
2.43.0

