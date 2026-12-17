Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA04A606A32E
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PzjoXVrd;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=EwPTAD1a
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EF0F660FFE;
	Thu, 17 Dec 2026 18:58:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ur6wCXlsN0al; Thu, 17 Dec 2026 18:58:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 800BA60FF2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533898;
	b=oacPbDj2nyXcM2DS10w9ipeFNcjYlh2L8hlX37C18MFue7m8/tmA2rU1ul4Z94iS+uNB
	 +Lz9MH8GBYAUo7TURtAqInlco8d/fp1tF3TaqkNCRZJ1kyGL1X8BUe+8Qsv+TS4Q/46P3
	 CsOVSH5i+cDlzpxuYUmoBkey5EB4zQ7ApVpRnuzdhtoQSyyk795lSG3lLr0ssfHLyZ5uQ
	 pP2W7/CINXxn3rpjQrEQZqTEdUo7vYv0QNCfGX+W8KPtb8possqZi7yIwAtjBQ4UA+Q9s
	 ssyAFy2Wz7AAr4QXxwfkIG7Cdlz/ri+aUz8H/G8jw361impdg9Ra53gB6aAeGD0mg5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533898;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PCoQYpIqHKYhk1EsvWpphaL2WvGsLQ7gBvjjZPbi148=;
	b=s8E67IzG3cT+/Rs72yX6X4W5hjgBq3MMxMSKmjAHgRc0kTB5dOvGsUdtaZiJ5j2d30M7
	 Ni/PZDk5nxZY/kPVltP3KjO8mSJus3RfqVK7gMrkPw7O530wESDPt0RJKKnd75JJonWnp
	 ujsJL3mLUUHxJZhuv8Tx+V/2jMl/50dH5d40YZAxzmJILFsV+EwNrzwfMC2cpuBUgiT78
	 Os45OgOsifq7JKtkaaidmSxaMtONvaH3J6DVvNKJCvr2Ox3N2xhkZBw0ASktAegBpSadw
	 y9YcP+U3qYlSNrO/93MnzklUzy3SjVltlWGH6j64h9K9FBiHIqQWN8xn7AVtC1keGGg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533898;
	bh=PCoQYpIqHKYhk1EsvWpphaL2WvGsLQ7gBvjjZPbi148=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PzjoXVrdvRbzs3e0qJd8M5UVqC78th8GpUEk/QuMJB0I4TBQ6F2IP8AqzIVPRJ/PA
	 aCJwE/QPYSvUJvhcHq6Pu46OAZFI9jwv9fFyCvc9bqTORjAjpDZ3y6JbdYYf/Edzrx
	 RTSElxVN0ucwOlhrZOMwOVEIqnYOL4PZDMEOvxb2in6IPpNpFJwJ+XiWO6ELdJQUS1
	 HCeZZcwIVct0De4mWh+s5YxAs/ytZjOR/mfL9hwCRQ9l6eOEPcXFzQxIr46mvfa4K5
	 Jc5AWR6lQcTsLDtluGBPBLEZ5M4vXPBzG00xREdnxSF8a0jP1bf7hPjw2RE9RZXPDL
	 fUby2rhAWLTvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 800BA60FF2;
	Thu, 17 Dec 2026 18:58:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F37CDF3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E527D400B8
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BC6qETTGIWAG for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:58:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 31D4140060
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d111::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d111::2;
 helo=ch5pr02cu005.outbound.protection.outlook.com;
 envelope-from=andres.cera@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=EwPTAD1a
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazolkn190120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d111::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 31D4140060
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PCoQYpIqHKYhk1EsvWpphaL2WvGsLQ7gBvjjZPbi148=;
 b=EwPTAD1as6v61/efRrqzN7JcZrs3eJSMN57LLdRtQk+kWvdY6f33h4mKxmvUVqn6gahDE7+Pts5hd69wHz/A4bAbf3evDl0kRQCqBmGZug8d0NjsgUO90+43P7/5fE7TCc825MFG7SQhVKChRPxbpup+9huUPA0UvmsgfPYLyvd4FRl1CMx9pr6KmIsE4mYvhQCq/1hGdc41S4+W3lfncAxFBGKTOsh2KO2L4sZ2oTLcHuIR0r+Gs5/Jcn1ApiUg7yOc2YtiGDhAuCtA5FRJp3y6ZcNRwBFikM28H9vYvPplEcQuDMSoY/qbQFrSKqFmYHLpW+a4Fw2pyZ0Be/+KmQ==
Received: from BL0PR07MB4132.namprd07.prod.outlook.com (2603:10b6:207:4e::18)
 by SA1PR07MB11896.namprd07.prod.outlook.com (2603:10b6:806:4bf::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:58:07 +0000
Received: from BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa]) by BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 18:58:07 +0000
From: Andres Cera <Andres.cera@hotmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Peng Fan <peng.fan@nxp.com>, Eugen Hristev <ehristev@kernel.org>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [PATCH v2 3/5] usb: tcpm: Do not run the state machine from within
 itself
Date: Thu, 17 Dec 2026 13:57:56 -0500
Message-ID: <BL0PR07MB4132220836596BB504741A32FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL0PR07MB4132D83AE2D5E20D921034B3FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
References: <BL0PR07MB4132D83AE2D5E20D921034B3FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LV3P220CA0076.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:408:2c5::20) To BL0PR07MB4132.namprd07.prod.outlook.com
 (2603:10b6:207:4e::18)
X-Microsoft-Original-Message-ID: <20261217185758.4192041-4-Andres.cera@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR07MB4132:EE_|SA1PR07MB11896:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ebbe090-d704-407c-6537-08df5c6fafae
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|41001999006|24021099003|25010399006|51005399006|12121999013|6090799003|13031999006|25031999004|260925184616899003|19110799012|15080799012|23021999003|5072599009|8060799015|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?WXZjRjF0TzFuR2JrTStONWdLdEJIeEl3cnNSU2pwdFdFNGNGZEZOeGROM2dv?=
 =?utf-8?B?aitRSmdPbm1qSXorV1hHelpyeHN6cW16SExDY0ZWalBvR08rSUFCYktDa3BI?=
 =?utf-8?B?TmF2UHBCVy9KeW1qWmdzeHNLaUluQ0pOMFhHaUI2QnB4NlQvOUpXU3huczFG?=
 =?utf-8?B?U1dSMXQzUHZQRVphQ2FUSVFJNHVkMGdGYTJGSi9QWUVabXVqbkE5aDhNOHhG?=
 =?utf-8?B?M1hLcnF2M1hOM1ZRcVE1UlQ0T2pOK1FrREg4S2pCeXlObml5RnRYU051bjBW?=
 =?utf-8?B?bnBXZ2JnWSs1eXJrUWdIakFGejh4QlNOL0kwd2lyTkJGWldSRWFVV1hrZHVa?=
 =?utf-8?B?OWg3a281TEJ5eVdBT3BLb0dZbTlBSW9CSkpGcWFLRi83ZjBPSk9lUFJTRGRv?=
 =?utf-8?B?bE82UGVRRVpmSStXd29qZXY0Tlg0RktBQjFMNGVoVjlGWnFWclN0a00wVytX?=
 =?utf-8?B?aEFGWUZmVkRNZXAxSmNHK0wydTUvR2Zjd1l5OEFiY2REbzhMZmZCRFp1MkRn?=
 =?utf-8?B?SEsyRmpBYmlXSFRNb3pFVDlhQitzOUxmRjdtZ0xQNXR5VUo3VlhWOHlhNXBF?=
 =?utf-8?B?Y0VaT3JuK0thWXRIS1BNZm4vRzIvMlJlOHg5bGVzZnJMWkx4U0FtVTQzMW51?=
 =?utf-8?B?VXRnbVVia1Z1QkhGeVZEMVowVVNlbVA3ZGhnaVBvamdJVGVhS1l6blVkQUZj?=
 =?utf-8?B?VkdNNU5iVkI4Nk9aekl6VEp4VFlPaUN2RWxtMzYzTVJRdjZHNlFKcHdQaWE0?=
 =?utf-8?B?RWZyWHJ3b0NwQ2JGaGdZMWU5WThIWlFTbTYwd0xnYmllL2Noc1RqMHJTR2g0?=
 =?utf-8?B?cGI5UkZ1VVJsQiszbUJwTGlMbFpVNUs5ZTJ1cnVKQVRlV2tEZWx1d3JoVlpp?=
 =?utf-8?B?OWpUM2FueGRqakhVbkhMT1VHbTJhaWJQUndzd1prQm0vS3hLd0o2aDBjRXJP?=
 =?utf-8?B?MnZsN092a1NRZytXV2JQdUc0b2Eza2t3dVZFSFltZUR1OWtvczdFTll2OHc4?=
 =?utf-8?B?UHNRc2pkZVFZTExtc0lhV2VGazZJSWkydlJDZ0kvK1pUaUpONUgwVVRQVWxS?=
 =?utf-8?B?cXRETGtOWE8yczZUcEF0eXF1TXpDOUt0YUZVSk1ReHEzeVRYNWh1NjRVTm5J?=
 =?utf-8?B?My94QXZmSEdsTHVZZlVlK2ZjTVVLUHVjY3F3Y0dsbVBuUmhDUGcwMzgrbmVs?=
 =?utf-8?B?dDZvVW4vTEFTbGVWUDROMStiaC9lOTVXV2hVM1AwSWkrdCtQUEg5WXFadmtL?=
 =?utf-8?B?cFMyNDJoRU1sSDBJTmc0SUJjMVF6WnZPTEYwWTBMYnN0cU9FWkczYmhMc1gv?=
 =?utf-8?B?NFJEQXNHU2FZdmhwakRCU2c0QkVMSkpsR2lFcGd3d3B1QWJKVm1JbkFWT1lU?=
 =?utf-8?B?YzF6ODUzcjVEcVpFZ3hsQi9rMEY0Smc3MGdXMWR3QktXOFB4a2pnVGd0VFYx?=
 =?utf-8?B?R3BZL284cVpqeXp1YkNsL05YSHRpN2pJTE9sSk9RPT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RFA3WDA1MnVBUlJOK1k1cmdBdXRLMm0vNDByUTRnb2hVWXBiRGpGdkVSN29s?=
 =?utf-8?B?TVp4b1pNNzRCbjQrTGE1VUdDVWRQOUpTTXVoN0F6N3RaL1pOdjVMb1RsWks5?=
 =?utf-8?B?d3gxSFpoR0JDSC9OdHhTMmxxT1c0V3UzR1JBSVBhYzFBd2tueVRhSGNzOHI3?=
 =?utf-8?B?MWRuYnZIWnpUeVVEU0NlUzY1NzJZZVRFN0FId1VIQmdtbEIyeG9VWFE3ejQy?=
 =?utf-8?B?dUdZeFVWbEdQUGZQb0swajh0cHpCS0hxSE1ZK0RxaTlteVA0bHdPUjZSd2U0?=
 =?utf-8?B?Z3VoVDE4ZW5RYlJaajJ5dWNxVloxN2VPOERDVkQ2S0RVUklydXpvaEkzajFP?=
 =?utf-8?B?emxEZWlPZEtZaHVhTVNXYURzS0hyaG9DdkFxYThPZ3o2VTJvY3pnVW81MWth?=
 =?utf-8?B?MUh0aUwxMGpQalhlV3hQNk5vLzllUGk2V255Tlo3R3o0Rkx0ai9hN0VpRDhE?=
 =?utf-8?B?NUFGSko0NEh4dVRkNnpPWitZdmQxcTdTNlAwTDNTay91TW9acjROUGEvM2Rl?=
 =?utf-8?B?amtBRFJIdjMxS2tJVC9BTlNBWWF4WktpMUVnR1hiVU9tWnJPUnd2MTdRajVw?=
 =?utf-8?B?Y0c0MmtuRDF2ZHhkYTJ2ckJMOG1hZEhnVXVRVW9MeVJveUl1SzZ1cnYzWjVW?=
 =?utf-8?B?ek5RM2FNcFNiVkhtMmpXdW9pY2kyNmlsaXlZSlVWN0xGZFNhSWZjZUl1Qno2?=
 =?utf-8?B?VklXTEYvWUNQanlnV0kydmtiSVBzZU1LVDZMZExPeWxIUTZ2RTl6b0tYamRs?=
 =?utf-8?B?OGQ5OEMyV2s3SzFjZE96K051bW9HbENVaVlsLzlld3VMUHJyWFJmOEdLam9r?=
 =?utf-8?B?a0QwdjR0Sm9LQmtHeVNJYkFDQk9RVEh4U0hEc3RFcjJGdGJXVTNXeExhU081?=
 =?utf-8?B?MGtac2JmVzc4bzlFdzZxU294d2MycTd0UmFnV3FmdElJVjdEUlhQWXd0UWs1?=
 =?utf-8?B?VDBhZTFENDZUL3B6V09PSnh1NFJwc3pPQ1A1T3pMUEdBVEppRmNwUEhWSEV0?=
 =?utf-8?B?RWRhUlRVc2pmd0hiOGJWOUJHb3hlSURFalBVTml1WWY0RFBRTW92ZUg0Zm4x?=
 =?utf-8?B?cnhsQWJFZFdsbU9BVFNUSFZnVjE5SktZUWNKWTR2VWN1SVhwSGljWWVoM0U1?=
 =?utf-8?B?dFNURDhHdHNKY3ZBdlBMQVBpQzk0WkE3Z0dYbkF0N0RrRGZnKzN1Q2NDM0RN?=
 =?utf-8?B?RS90U1lQUVpuNHF6c1I5Yyt2SWpxWHNudTBaUmpFREpRTDJsKzlWUE5jSWcw?=
 =?utf-8?B?NGtxazRXQlk2cEZ0MDZHb1g0eGxZTFJTbHJ6MmVsV2JvLzQ4RFcwVG8rSXF4?=
 =?utf-8?B?NnllRnp1WEpRaHRhRzRaVjRhdlJBdzdpWWxKVkxDNUlUbnJsbzNVVVpBbFJM?=
 =?utf-8?B?Nk5xMEtZSHVWc1BYbG84dUhwWExVWDY5WTB3QVVpNDBZcFAxbEZzQlRCbC9r?=
 =?utf-8?B?cGw5WFYvK0M4eEcxUnF5MS9qOHZVNXg1SldTbFJ1MzdXQXNWYjJoMTVXWWNq?=
 =?utf-8?B?cllpVW9QT3lQcnRveDRZVUcvM0ZQc1dTUkZlWUlmS3FHMkwvQzdDY0ZNakEx?=
 =?utf-8?B?NHBsa0lXVUdYb0ltZW1ranpKZDcySTZRUTErdFRCc0JKeHo0TUwweTh5Zm1r?=
 =?utf-8?B?QjhBS2hpRU45OTM1OGVJSkQ0TTl0Q3dhU1hMVlM3NzJ1OVViRkpTU3NSOFBQ?=
 =?utf-8?B?ZEc4c2ltM1B4Mk4xM1NuWTBXTDZJNUlNMjBZd08wYkVQKzFDSDBDVlNwSDdG?=
 =?utf-8?B?UEl1VjVhSVd1ZzRWSWZZek1VMUtESFprWWZ6NXdCTDhlb1JtV1plbSsvdDMy?=
 =?utf-8?B?Nm1aZXZXMFdSRGNKakRtT3M4S0FTQnIwaVJmTWdaczNLaFJsWThhaDFNQnUr?=
 =?utf-8?Q?A9BXpmWlhDBkb?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-13ed7.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ebbe090-d704-407c-6537-08df5c6fafae
X-MS-Exchange-CrossTenant-AuthSource: BL0PR07MB4132.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:58:07.3109 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR07MB11896
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tcpm_queue_message() runs the state machine at once, and the transmit
wait runs delayed work after every poll. Both can happen while the
state machine is already running a state that waits for its own
message to be sent. The nested pass then starts a second transmission
before the first one completes, both waits share tx_complete, the
current state is entered again, and the nested pass clears
state_machine_running under the outer one.

Leave a queued message to the running pass, which sends it once the
current state returns, and run delayed work only from the polling
loop.

Signed-off-by: Andres Cera <Andres.cera@hotmail.com>
---
Changes in v2: None.

 drivers/usb/tcpm/tcpm.c |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/tcpm/tcpm.c b/drivers/usb/tcpm/tcpm.c
index d6c0be82..fa7806eb 100644
--- a/drivers/usb/tcpm/tcpm.c
+++ b/drivers/usb/tcpm/tcpm.c
@@ -163,8 +163,6 @@ static enum typec_cc_status tcpm_rp_cc(struct tcpm_port *port)
 	return TYPEC_CC_RP_DEF;
 }
 
-static void tcpm_check_and_run_delayed_work(struct udevice *dev);
-
 static bool tcpm_transmit_helper(struct udevice *dev)
 {
 	const struct dm_tcpm_ops *drvops = dev_get_driver_ops(dev);
@@ -172,7 +170,6 @@ static bool tcpm_transmit_helper(struct udevice *dev)
 
 	drvops->poll_event(dev);
 	udelay(500);
-	tcpm_check_and_run_delayed_work(dev);
 	return port->tx_complete;
 }
 
@@ -481,7 +478,9 @@ static void tcpm_queue_message(struct udevice *dev,
 	struct tcpm_port *port = dev_get_uclass_plat(dev);
 
 	port->queued_message = message;
-	mod_tcpm_delayed_work(dev, 0);
+	/* A running state machine sends it when the current state returns. */
+	if (!port->state_machine_running)
+		mod_tcpm_delayed_work(dev, 0);
 }
 
 enum pdo_err {

-- 
2.56.1

