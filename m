Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801679;
	b=lWdBkBZPQX9G+O9VDGGVdJLZ8+kKdeA7vGBKkEgyOZorSeg1mc+tMwqMxSutLaQO3Fia
	 6HuNQrXL6jbssQsfCXVQh/E65ZfdHQS7NWUsPoIFzwpYtQzULabe9ykd9y3bN2K8iJVrN
	 MMv/q6bvykJD8aAY+pOPXHn1GnKfbeP7CZMX7LP6Mfgy4U/TJAbIf5d+Eml2VCrXQFVqx
	 PBHuk4eC4Qw36BlxLhxSvHmD5Wbutb2vIa06kRcv/AIBfxPb5ELBUzZhPpzwZOXwtr900
	 sPBzEjQLxLQNNpFxg+d7Frrk+GeK27OXG17SWdL41PmLvTW2DD+ECTJUb/4oHfzfGkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801679;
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
	bh=yrR01rOJY3K8Z5bo8YSZf3JZxMC0rEQ6rnE9L8YnGds=;
	b=V2UP1sJH4f0OQCpjxdUEEtfDWZ4rEiqQEzo10tmdGC5ERYL7/rRYeBgSHgv+44+yq5po
	 SfbKPr4YeM0qQH6mmQ8q4BkRRMDbCevl5TTv+Mx6FVavMAX/+UUH81qvO1OnlU5fCT/vd
	 cflL/QU/iGxb2WIZJV7PgpAsqY2W8TMP97NNb7kpT4Wip/etjXTep57YMCjMVcTFnkmTL
	 PAPaP7Ihve4wG97BngokUybgH/mIRMopDIZNHrj2hp/Lc+XalZjKtKrIXgC/3JYOI2oVu
	 zeQ0kQSRLMaajDb3XZkF/LjeWeulw+dBoUj49lTnZI4kYkn3JV4t+0+4XLaoBXQ1GMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=U+1uiIlO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.29
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013029.outbound.protection.outlook.com [52.101.83.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B88560A3828;
	Wed,  9 Dec 2026 07:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B88560A3828
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=U+1uiIlO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xYqJVxsHgOZ2kXofSHpOkFtaIwxmLdbU+ozPW5d33AWNEjRzFUqNThBVhS8X7vPV6097pvexkHGbzEuCsNHw3VHWcelJMUwOeLSLZk72lUg6SkSWvcEH4DeDPmUq4MVbU7CWn3lTACL4n6OBpnCGeiwkJoPkJh3QtZNKxlUNnKpr9w5stOoc4Z4JYiPDLY3TVVhX5bRVZRQm5/QmENJjKEDUudHTwXnWtEz9/kd0ta8lFhHF0+qHtJdGwYY2fnOo9bdYtG0tpk7TpuZ0oBLnpcXmg9TqjxzsVoCfEcJHskHnBr/DXZfRyDsl6GYQFcx26hfrq8KO94dyofdrA1a4CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yrR01rOJY3K8Z5bo8YSZf3JZxMC0rEQ6rnE9L8YnGds=;
 b=cHzSX4LIu9q+/y3FYpON+UBXvr3ibIgZTvbOtNHg3dswqQ0n09VM+Axr+8OKLhFimtQMsFaihXDXBoc0bM11ztOMOkrwDop0gWeULABQvaFBdwzgEpzgHRjWAZyl2DYBm7RqbtLvgt20ZDwbcJxDe62YAyGLRERm7tbedz2NOC7anvgAvFN3aT0RHmQrH4Kdlef52ig8vwx7xI+kNXFABMh13D+pvVFSJX6LozKUpWb7oC/XR4ZmY8lIkmHFGqmXAyK5waxCz7AZpbdk5JjFYPbXsCZ8RriFWWa2ZB5KOXdccny7hEccT3WR3sd8iXogU2UizeFLW+LjlCzO9mTYng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yrR01rOJY3K8Z5bo8YSZf3JZxMC0rEQ6rnE9L8YnGds=;
 b=U+1uiIlOkxLpFFZhEvz1THDfO+PA6WozAp1Qhdcb5C/jUC9UhrHF93SXJTJvH/INFmeyyn6pFxWA/Qm6ovkeILsH3SMdZ7LoS4GMqXOaFtfO+wwAQhb9AoAFtCoFhGnOnGqRBunOgPINdPEW4NqZYuqKfmSIG5cs0unAi9V3fHA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by PA6PR02MB10738.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 07:34:34 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:34 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:15 +0100
Subject: [PATCH v2 12/22] ARM: dts: samsung: exynos3250-artik5: add blank
 lines where applicable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-12-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1869; i=henrik@grimler.se;
 h=from:subject:message-id; bh=3ZndStexNNkILmHYg0I3oEdBOWsXK4ICaCP+r2Wh+CU=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRjA0k6dGut4ent7n7/2nRPcNp3+xSZ1j87i
 2Qg8DJL52uJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEYwAKCRCwB25JC3Fh
 ax8gB/kBmuuPiCeGQnrSBIdHKaaVtNXcqLcXJgVKilih4IB7NBVDlU0zNPwLnY2FZ9jIWyoMQ2G
 9SKX5/BboEEQgbVqixOF8e4PBvUW6DzdnSFFJrNRGj3LblDb6mI5AyAGeIITlmjGiAe9sm0Enr3
 /fbOeKdyRIFj6BD8W+xNqPw7CTNC+NyyjJmb9vAu+yMviLYKGJrSVF4AdiWAtARaQgP9ZMtMDqj
 LXZ0XjArmTcbbPRXVDqTR3jjm+/eN3h+dnQ+KzyP/v0eIUb/JcvR9+pO0jHDg+r3vFvxzHBghr6
 sG0G4U6yIfNj1vCtsz5OX9pA5MTGuCM2OqQ7xB8mOUNH4ulo
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0025.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:a::16) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|PA6PR02MB10738:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3238ade1-51da-4dee-b504-ee311ae62576
request-id: 6645bbaa-457a-45a1-5e1f-08df55c6deed
X-MS-Office365-Filtering-Correlation-Id: 6645bbaa-457a-45a1-5e1f-08df55c6deed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|11063799006|56012099006|261009223027099003|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	1XFPU3s3Q3hCLGMe6/3C978BLOIjrPccQfcjXL5SJPGkiYzCVaG/TaY5Ekd4VumOGR13qM+3EoFruPgQU1IyRRJZNBteFbeMRDbAQGv+jligi94XM0SWsKdrOmnWbwi4E+TW4AWHjAJS8qBkkbsJluuzfq2uQGaqJnbRbQVlvrhn/9mqBNvQCUU/6z/xH9QIm2UtCCDKWwZe9Be05pXLiIG/T+UNRjsCeNOdaA0XcDzPpZk9DgmYS2TqcHPvYGyRI2jFztKue+LAffBbhKP1g37hwUEqoX+J+22cQ9UlX7+jeDgGRxx7+F7GLGHnQH7jiGqG2Rg1it+HOyCa9nibw8NNqqaa89g5wkeDAiT5q/253NEioXN+HZiIDqO1ngHbogA0wr/0z/xldS+hTDe66XpBP4irRWndi4VOylaKas54AoEORBOktHevUcEtGp8n7GU7p+3cslsSWyjbEgWJLJyWP/vd41HeVv/+SXOsoyAVh/EEIAe3k5IIwgn80sjVfaUalGoNvdAJ2V1oDTyjCDOY6YnxU+3Ue96w5RLW6InShk/9eOnCPef74mJ8evyIjrFGRas3zKrkhjrxGCt0ZPJwa46YAPCdhla2wCsPDEqmInhbP0Vvi6wOM8po3Bqdt3s3fWiKf7ZF2ghYuwaOwS1JFZ1J99D5jDzgvyDX+5s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ajB6S3RKSTU2UVpNNGJyRFM5aG9JcG84c0hPQlU3ZWJKSEdTaW9sR3ZBV3pL?=
 =?utf-8?B?S29sOGhtSlpiM2J4dkxva0VqQm9WQWZIenFYTjNhNjhTUmRtcjZGU3NkNmho?=
 =?utf-8?B?UlZWTGpyRk83S0l1UG5aYU52Q29RZXg3WEphS3Qxb3dlMFZ4Zm9ENVo4UTZh?=
 =?utf-8?B?dmZITFhMU0h4K1NFZ0dGT0VmLzR1VkRkQm5WKzZYR21rL2RQL0hLWThpM2E4?=
 =?utf-8?B?UjBhNjgxVTRnL3V5NVc1QjNCdkJFQzlvcjVDZ3QzL0FMSE9YeWhyT1FNSnNn?=
 =?utf-8?B?ZFJmcFB2eDJRNnI1ZVZLZi9ZN3NGWTAzdXFUNGRlRStVUVFzek85SW15YmFG?=
 =?utf-8?B?N3R0SGh6SWgxb2RTZkZrdlFSOU9SVko2SVdTMERGaGMvcW9qVW9hZWw2SUVM?=
 =?utf-8?B?K3Y0L1NVWThqcVpOdTc2eEJ5ZFdmalFGYWJ5YTZjL2IybUxLWVhleStCUlhm?=
 =?utf-8?B?eFNObVRuVm41RXNrVzk4bWEwUEY2MFdlaXlXektjS203ZjQ5d2hHMWsvUWxx?=
 =?utf-8?B?OGZONXY3bjM5UWdkYkJJT3E0dXBKNkRSdk85RStyRzFRTFN1eXZMTzYrakhJ?=
 =?utf-8?B?UjVXcXNkS3VSZHROcWllRzdLai9kbmxkL242QVMvbU94SzIybkJxUk1qQ3hG?=
 =?utf-8?B?dHV0ZnRrTUYwMFg3Umh2OHAzdVNrQUNWZHhFam1BcldtWi9SUmkzYndoMHFq?=
 =?utf-8?B?cGVXRGhUV1EvSExrZis4V1ZtQXJKQkNOMHpRRUdkS0M0NVlUcWNTdVpXTDNZ?=
 =?utf-8?B?UjNmaHB0dXI0VFRZWFFxblFoSFdrQURGc0QxVXpnMVAwdEtSdkJFYTNuMmFN?=
 =?utf-8?B?NStIUHA5bkNSR1dCeU5BUWs1NGpWeWUrWld0RFdveC9ZcWc5aDR3MUQrcU1j?=
 =?utf-8?B?a0tKaC9SbGkrM0xlRDE2SlVYT1dLWjVDUVppSmtpclNaOENDMHZLakE1RFh3?=
 =?utf-8?B?MGVOWkxVa3ZCb3grSmpJdW1nRGRoVUhXYmluM0hpMGJrUjRpdy9YNE81Mmhs?=
 =?utf-8?B?YXpraUoycFFKdnBnUnRLTWt3bEZjUHZ4MXVLbDRKRUdKT1loc2VVbUZBY1RU?=
 =?utf-8?B?T0tvT1YxSUs2Qk9SellZV3QyL1VKdUF3OEExczlsbHVtaHFCZkV2SS91aXpN?=
 =?utf-8?B?Mm1XWnJLekNmWjRPTU1mRVFPTkx0ays3eGdCd1NHT2NiRmZRNDVtN1F0RFJW?=
 =?utf-8?B?SzVMTXBIRmEwY2NZSnZyc1hYZGdqaytJNVhKeXg0a1BpSGVXUTVtMjl1WmFO?=
 =?utf-8?B?U3oxcmpINEVOeTVhMlF1V3l2QjJRK2dWbDh1UTdPZnlJcnJ2MU5oUjRtaWRX?=
 =?utf-8?B?cmw1bmhaeDhidGNYYkEyaHJrRS9nbVg4NnNIZnR2b2piM2lOVTVrSzd5Mkxk?=
 =?utf-8?B?eWYxKzI2WFYzNzdSdG5yaWFLM0d0amJSWDRZOTJqQmpkMXlCYXZ5bHRRYThD?=
 =?utf-8?B?WmUzSk1uNzVQRFgxbDFLZnJ4MUlxRWQ2Rm5vYjJPZlBRQTVLTjBnaFVZNDVk?=
 =?utf-8?B?Q09YNU1ycTdYM3h3WG9TSnlXNENhcTJoc0xvQkdoQTBiSTcvY3lBSkFYR1Bj?=
 =?utf-8?B?TjF5eTl5d1B2ZFBsOVdrTE5vMmpka1JnTmFHSDFJUkI5Sk1YZFdTRVQ1YmJv?=
 =?utf-8?B?cDkvVTErWjZ3ZGYrRlA2MDVySFk5Nm5Kdys2RXJ0ZGtiV0tzZWM4cUVqUXhM?=
 =?utf-8?B?NHl4N1Qva2tHdFFDdjlOV3I3aEhMZ20wd2RBS2tycU5iSmNTY09Za2hLRUM2?=
 =?utf-8?B?SG1ORXovZEYxZFpwTlVxSnBmbytUTFZOKzdQMXZBVFNXWUhzUHVNbjFLRnlE?=
 =?utf-8?B?dlpITWFxbUY2MDdpdXFHa2U0UVFLTUloZzhDRWp6QkVmLytSQUxuMHJKMmtC?=
 =?utf-8?B?bEtVNFJwVERtSDB0bTdIMUh2L3ArTDM4dHBOT3k4d0VQVmoreDlxdUwxaHlH?=
 =?utf-8?B?MHpEeXlSQmJnUWcrM05KOFN5MFRHMTRvaGtVOWdMeTRKRXl5bEYvVkc0MWNS?=
 =?utf-8?B?R1c3eFhNVWNWMFRZV1pGVjFjQXBuaU5OVW9RclUvekZ6aDFTc3hmaWV4S254?=
 =?utf-8?B?Y3VRcllOTU5DUVc4L0p6cEp0clZmV1ZFYzZ6SVpvZVdqUmtEbXBwTTVEMThE?=
 =?utf-8?B?MnhuTkVHd1MrRmdIZU1tVnlrZHo0TVVBNUhtbnRMTWovYW96V3hyeUE1bFpD?=
 =?utf-8?B?NEZwYUZUNENzZkxrb0ZxTUtBVnN5Sno5djJDWDIwTFI3SE5jR1YvYm9SbGdo?=
 =?utf-8?B?R25OT1cxR0hZUUZlZWMwa2t6VkdSak4xMDIxZWhZcGtPbmQzNTJRR2tDaEZ4?=
 =?utf-8?B?cTc0U0tDUzBaWm9mRDVjWStGemI4L0tlRDM5MGhUZnl4Zm9hUVNIQT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6645bbaa-457a-45a1-5e1f-08df55c6deed
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:34.4375
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cvW9mWouDqszM93ZXNUvxPkpXPzDT4Dsa+W3O31uXwwzZHghAlJmx5sfy6NPIIlrmaducHLuH/DU+eRnwg1iJA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR02MB10738

Children in nodes should be separated by a blank lines, and the status
property should be sorted last, and follow a blank line. Add the
missing blank lines. Fixes dt-check-style warnings like:

  samsung/exynos3250-artik5.dtsi:73: [required-blank-lines] "status" must be preceded by a blank line

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
index 059c0f44e164..dffa20ab8580 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
@@ -44,6 +44,7 @@ map0 {
 					cooling-device = <&cpu0 5 5>,
 							 <&cpu1 5 5>;
 				};
+
 				map1 {
 					/* Corresponds to 200MHz */
 					cooling-device = <&cpu0 8 8>,
@@ -70,6 +71,7 @@ &cpu0 {
 
 &gpu {
 	mali-supply = <&buck3_reg>;
+
 	status = "okay";
 };
 
@@ -77,6 +79,7 @@ &i2c_0 {
 	samsung,i2c-sda-delay = <100>;
 	samsung,i2c-slave-addr = <0x10>;
 	samsung,i2c-max-bus-freq = <100000>;
+
 	status = "okay";
 
 	pmic@66 {
@@ -331,6 +334,7 @@ &mshc_0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
 	bus-width = <8>;
+
 	status = "okay";
 };
 
@@ -356,6 +360,7 @@ &mshc_1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sd1_cmd &sd1_clk &sd1_bus1 &sd1_bus4 &wlanen>;
 	bus-width = <4>;
+
 	status = "okay";
 };
 
@@ -401,12 +406,14 @@ btwake: btwake-pins {
 &rtc {
 	clocks = <&cmu CLK_RTC>, <&s2mps14_osc S2MPS11_CLK_AP>;
 	clock-names = "rtc", "rtc_src";
+
 	status = "okay";
 };
 
 &serial_0 {
 	assigned-clocks = <&cmu CLK_SCLK_UART0>;
 	assigned-clock-rates = <100000000>;
+
 	status = "okay";
 
 	bluetooth {

-- 
2.43.0

