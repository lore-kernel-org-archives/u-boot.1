Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5835A606A326
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XRk1nrtk;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=rmyrRPcC;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=gNFFEAEM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A3A640B77;
	Wed, 16 Dec 2026 15:58:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TFG_qgb6fd46; Wed, 16 Dec 2026 15:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4781D40B2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797436704;
	b=R/NM7VkBoR2M+iPdmAuOTuAQk3h7cltUCXYPQeDZpydmPVaCtLFvUFAQZcjrNTEo8PgO
	 9lNZAEbDeBkCSaib0/XQADK5h4vc+p4O1fZp8SwU7JJKq+kSyfr9+Ul/hBK+cmyhQqop1
	 fReI7KAaGhAiDF+hWCIsj5erTuW8CWNuzXUBE0rVBPr+FLFWGli8BCgT3byboXiRjEYMn
	 7o1Zl2TOLdCaY7woceKmJDVqGpIj/waQIzpS2NLV3JZTrsp6GzWwBWPj3QGT6tyqLyiB9
	 A1CUkS7nDnj0LdPdXu5rWLlWcx3FSyu8N8jboV9IeOI9gNWCHZYJISG0DudV0QVXA0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436704;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:DKIM-Signature:Received:Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Hu7CNdlQnx4Af0CPSoyV3gPPODLtnxMt1qAYjaretCY=;
	b=OVO7Thd37zE9yoi7Xs9hHSuYKKwM+UOHFAyR4309XhyITDt5wu4ROfE3fPyaUok8toH+
	 8/OC0FAoPlUBUqw4FFzenWgZODl22KD7TFCafiDUrfcHlI0+zAoN2BRLicSfEcOo5H170
	 7ywQOfDofuFN+Qf8x92T+yVEybF0I/ItOrZJ2Hs72sZqv5/iKF2eK0WqQsEBKS4lliQyz
	 ADSEExZOGrFuqSgYSrSMVNbktXF/cXq/08uQMhhu6APC7t88ni4Ahu9fCHN7ghrsLdsMy
	 zs6SubUu3nqnzmQbN0jfqYwtmEzB48mfokecr0nasqrC7z5GFuyKVoI+hfXjEVhT9og==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797436704;
	bh=Hu7CNdlQnx4Af0CPSoyV3gPPODLtnxMt1qAYjaretCY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XRk1nrtkm340xVXETjRn1ZfFtyq3UBVmGfNL+nP4UmWQ98T65yxAqn+SL9ZVTkczC
	 DLmtRAgrWmY4csPRZKDKRM/fP+qKH675crUW6KYn3s78I9cp0d8TcHzwLovYwdrbfM
	 bgqDjgmUnANPI4V1Z2DBZ1eKXr7RjHTeMG/7oGrEWfurLC7xM9dpIrFPnc3ol1tZfo
	 IR7cPVnjhe9S95jAx9iPiyY7ZJn6yiaUpTkE65DDP9bpS+s2G5ACTjdoocN2UJx26Y
	 IzSY4X8e6mRrandi5TMIK9LurIkkrkinZTZBR8hU5mciHj49U/MH1T+UG9U9Y29+5k
	 WB42COAo+h5tA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4781D40B2C;
	Wed, 16 Dec 2026 15:58:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2BFD04AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:29:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1D4E2406AF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:29:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JM2UpYff8Jxv for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:29:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E6655406A2
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.135.77
X-Greylist: delayed 2359 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 16 Dec 2026 15:29:57 UTC
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=analog.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com
 header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=rmyrRPcC; 
 dkim=pass (2048-bit key,
 unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256
 header.s=DKIM header.b=gNFFEAEM
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.135.77;
 helo=mx0a-00128a01.pphosted.com; envelope-from=nuno.sa@analog.com;
 receiver=<UNKNOWN> 
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com
 [148.163.135.77])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E6655406A2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:29:57 +0000 (UTC)
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
 by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBeqnP3454093; Wed, 16 Dec 2026 09:50:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
 h=cc:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 DKIM; bh=Hu7CNdlQnx4Af0CPSoyV3gPPODLtnxMt1qAYjaretCY=; b=rmyrRPc
 C+EdYr1FHwHAYinpUGvhM/JOpTPLV58Ao9YiWd5YzAJxPaIqgw2PDO+5PgE2Bjul
 ua+nuCRpzKM+8ed3WAdGTEVkk5SY5CVHA7oiM7Lka8mEEEXSpCG4bwqSicnOJTdW
 67sqbwPudLOgUfl13Er6aG1bb2VeZgKbpTpf+e9gZNHoeevf4eBUeeiqeBT62noq
 H4wVoXvpt/lt8uLw6z+V2vdLWDX0/yaeuDiicz4iSJmDhCKJh8n1d76kddRUu9H6
 hBdUbzOfONbjuYFzLsKYuzReer3ZaIG07DOLaWJlpNqdwyJlZcNHW5LAVotg3Gzq
 HZtMJoEmgTcCOvw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=DKIM; bh=Hu7CN
 dlQnx4Af0CPSoyV3gPPODLtnxMt1qAYjaretCY=; b=gNFFEAEMC5STiUs93VQfw
 SyCnVXpigQCMCSyDglTQ77pxDBXR7CtcA0tVFG47jTH+lEHC8gWLBIKf4xUtFzjN
 gUEl1HTU47lhPpTuqqtx9w38gEYTr8FbpkH0hr4FkoGjadDIhfjyzkcJkXR6VwJe
 PoWDcAl/euOdvUthLfYCHJL7c+7x1uR8FHaCVfV9oRa0BSS/D5CXH13xJCtcolkw
 uXwOIy6Oqz4E/cGn8IL8ADeu0SYNeE4rKLsuPXV7bUEfuxhOt9oe9Y4e+oaq2XPz
 VcnHrI0wNwmdCRGsNcg0h6INYg8wmsQ9UqDZEb29frNfyBDyAW5pl+GPnPGgXoxk
 g==
Received: from sn4pr0501cu005.outbound.protection.outlook.com
 (mail-southcentralusazon11011016.outbound.protection.outlook.com
 [40.93.194.16])
 by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkaxp5cw6-2
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 09:50:36 -0500 (EST)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LY0PR03MB565946.namprd03.prod.outlook.com (2603:10b6:404:214::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 14:50:33 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:50:33 +0000
Date: Wed, 16 Dec 2026 14:50:28 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Qasim Ijaz <Qasim.Ijaz@analog.com>
Subject: Re: [PATCH 2/2] cmd: clk: Print error codes from clk_get_rate() as
 signed in "clk dump"
Message-ID: <20261216145028.00e4f36621e55352@analog.com>
In-Reply-To: <20261216-clk-dump-display-error-v1-2-b8e6df0e7247@baylibre.com>
References: <20261216-clk-dump-display-error-v1-0-b8e6df0e7247@baylibre.com>
 <20261216-clk-dump-display-error-v1-2-b8e6df0e7247@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0047.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3e::19) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|LY0PR03MB565946:EE_
X-MS-Office365-Filtering-Correlation-Id: 3dd1459f-0217-4edc-5fa0-08df5b83efb3
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|6133799003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: LOW4YojMU6jyIdqBjX5ZtRx0pTaAtPENmVFDJVz65YqfAuQDeEO9yfnFD4xf7kq51HiSzjICbaXhhtQ5+V+A5P882DtUZlEnOQg0wlKd0jGoH56l4WUkVwM3vkGIgwz8hZrGKRY7XxCoYtXrra4HxM4ba5ba9RlJ5kwV8qxQDX1L36Gxh2jshBRPMUKHIammo2J+tHEsInn4J5VyJoH0kEZn1QpKA5giXSirYAaIUuWwGVa7G5ZvHyufVMXBDwuLcWEp4g0U4NYL10l81LpZUhv17Y2VNDj5benP7MiOiTGnkBxt/1RHbVFSMK45aFanx5AopSTTnpV6kjYVodYOmHRBLPFKCpKnG3hbiIAThAacV4h80SgYKP7EnT4h5E3oIr0nz/zjfxwzT4FCpnRAzs4Y+0wx9BBigNYCMZ7kzPAAAcU0O5Rib/uz8GupiQ5y4faRFUTNVkB+6cWz89kneMFte6IVtACS3u2qcl9IP+nLTzScXPK5jitWP8Wt5wLrLHBgFyVW/hSmnZbrJ10tkrBrygTiMrw8aTOibBsfW3sZ6Ua46vMtOb/esfLYV3W97JAlFNSwr5ZMPHDsF9xMTvn+AckuK7E+g30hPTZgORLwtg18f7Eh7ZYRZuDHEa+sSgQNZIZllfHMJgJQg6SJerWyTOgia1W1PDF+N784+J0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR03MB5469.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?KzVCK1J6YWJtSXdaTXVKb3k1M0VoSU5MMUhpajliZFBicytHRGU3NFJwQlBV?=
 =?utf-8?B?REVzMlRnejhGa2N4SEczRzJjWm9xejJVUXN4QTV6V1EzQWM2Qy96SGtJTDNs?=
 =?utf-8?B?MVVMSFRLMVJVYUIxNktrMGVqaklnck9xTkppRFcxbTRFT0pFNVhsZDh2aGZi?=
 =?utf-8?B?YjlQcEwvM1Fqa2ZlSXZTTWlBM01tRVM3cm9YQUc5UEl0UFF2NDFwMFJNS1Ro?=
 =?utf-8?B?ZEEwSVJnaUZ0STV1VWo2Ym9JNkNYOS9xZHhCZUl5RndDVFNpUFlreVlUM0sw?=
 =?utf-8?B?UUxaMHYyVmh2RlBiN2JrTUk5V1FCU1dIN1c3SCtmZEJlemJqNHd2cSsyUHNZ?=
 =?utf-8?B?OENLTldFMmhBZkYwWTk1Yko3VEJGcU9DaU9oT3c3NzI3SkJnSkptSDl5U2Vm?=
 =?utf-8?B?aGZPbDJiSVFGeG9qY3RURzRLRDE3L0FhVmdtUVl1WTlOdGxwRFQxeWpLM0d1?=
 =?utf-8?B?UnUvYmtmVGhFRzJCajZTQy9BMXpQWDR5YjByR2VHODBQSzdzdGR4enNGZUk1?=
 =?utf-8?B?QktVT3QxRkVUaEt1Z1VGMW5hODQ5RndKWGxlNWNKMDBVQ3hsdUlGbXlidXBk?=
 =?utf-8?B?ZlVUWVZTQjI1NU10bVd0R0tJd2ZCUHVPUnFlTk9WV1RyUWVEWFp3dG1NZEo0?=
 =?utf-8?B?MmlDTExNSW5NT3FSTnR0N3AxT3Rvdk15cHd1U24vaEt4ZkVQQVlXQVBielF4?=
 =?utf-8?B?L2QwRXYvNktKQnhSRHZyMWZNcWE4Y2xoSzdPdFh5ckIyQ1BBaWJVaThlSE5i?=
 =?utf-8?B?MUpYQ2oyMzZvay9WNFFzL0xTQ1d2OTVyNlNNMmw5VG85TVRjeStQNk1YeVFr?=
 =?utf-8?B?SGM4VTZvak1wOVB1OCtMRWwyanY1bDF6bENiN2lpMlZpZHBpNzRFQUhsVm1J?=
 =?utf-8?B?RGUvM2w4TnNjMXZWRzZzaFo5VXNVaElQSHR2RGlzdzZYL2VrRnY5WUdQTkdi?=
 =?utf-8?B?dEVyRTZYSEdNWDlHTnpNZENuRkVTMklwSVEzZ24rQ1hLMWNFWC96c1BPQ1RL?=
 =?utf-8?B?RFZpUndTYTZJTnM0WjJhaldPWHgzS1ZwUGExOUwrMC9aYzBnay91MVduTUhq?=
 =?utf-8?B?ZmU5WDdxbnROSTNnMEtrenAwVmY4MGlwQS9qczZrWFphUGhOUHl2dFdUTXBC?=
 =?utf-8?B?eGRsZGhVTmhOWC9CcDhvSEM0Z0hHSlRJY3NjR1FIUDZHd09lNGMrS3V2eDZK?=
 =?utf-8?B?TnV1U3VtZWpVU2VKNWdndEVWLy9Uc3IwV0xMeHprcTY2SG9FVWZ6YmFyTmdR?=
 =?utf-8?B?S0d2U0h1dE1xLzNQK0JDWFN0d05XU253M1JKUUw3K25QRFlOT2xyUy9ZdjNl?=
 =?utf-8?B?RElPRDIzTHBZb0ZkRE1oTk93N1FnMFFPWjhYNlBXeTdCcDVnR0RpdFJVak1K?=
 =?utf-8?B?S201TVRGLzAvejRrcVFJckhSUGpPUE84OFY4VHJPaFRlUFluR3k0RXQrcDB4?=
 =?utf-8?B?bmZxSGgrN0VxRVpaaU8zR0diRTR6eWl3NjdYZUNrS3lYQWFzTkJMNWt0SkNn?=
 =?utf-8?B?LzRnekIxSCtVTlpSTlFtU3NsV3RoRmpTd0xMQUZ3VTFud0FXNTVBcVpJOEZW?=
 =?utf-8?B?L0J2U2lqTjNCdXY0Q2laNW9SM3dJSkVnVi95TUx6QTlXVWRiY0RHYUVEVWR1?=
 =?utf-8?B?a3I1c3JHVTVQNmd2bHIzWmp3N1hNODk4NzE0Wm11UkhsYnhFRDZhclphOVNz?=
 =?utf-8?B?cTRNVi9RRG1FVWgzUCtWcndueWpxZzhBRENwQkdEb3lUNmFhcmsrdTROc2Zn?=
 =?utf-8?B?M3Z2eWZwU296Zjc5SmlLZ3BzTXdQY25vS1hvYlhaUW1rR2JHdXN3RjFuNXY3?=
 =?utf-8?B?eFR6a3d3QVZUZUZTb0xCeHVCOW5UaXAzR1RzbyszeDVxd2FtVTc0cnZCYXVG?=
 =?utf-8?B?T1NxWVlqTkJOVDZaMkgwZEJmZnI4dXp0cHJFdzZmRmR6MDBnYjN6eGRGRkNW?=
 =?utf-8?B?OWtGaTBZRjl3OHpsZGd6TVY4UHErY1hMK0pzTG9MUDlZTzVSU0FoVGxMRFFz?=
 =?utf-8?B?eldwUjY5UXp3UFUrSnpndXN4LzZZdk9SWVVUM3llVEZZYWtYa091TldJVTZp?=
 =?utf-8?B?aGl0aDhWSnBHcWE2a1luaG5rOS9IZHVKTzNqbnYrN3hHV21kSURSQkJscXF1?=
 =?utf-8?B?VFIxcExDaVZnTkFkQUxOQks4UlpyOUlxMW40djBTbFk1SU56NTMvREhNbm9m?=
 =?utf-8?B?ZmJRVmxOT1VZa1gzVXlZOXh4YmhFVHRFUitCVVU0dDJZZlpBWmNJdjhDaEVW?=
 =?utf-8?B?TDA1d2taL1N1dEpxK3dsSktkNkFaTkdtQXVlcmVRY1l6MloyYUxsTHM0dVk0?=
 =?utf-8?B?OVJpVUFBc09xYVBNYzNpc3lxdVR5VEg0bUxhN2U0VXdRVnV0QURmZz09?=
X-Exchange-RoutingPolicyChecked: clXefJjNwLrxtvlEVlDllvBkDe+6WueQ9ctWooaxBXGbY5WcRLsOrRw0MftmNWIXeLEi/hi9HWtc/3QWPVhNaawgPjA4tViPnq15y1s3IZ/X1EBKUserr+cwB4KCQGKk/yZGsKbpjcn/Q9Bla4pcGcoeSOAr/Qj8aE7rjrG/s67tKmTO18PcC7oHZfihgcPuf6y1sGw+L+oUNqUNMLqmVShkyaKRkIFpSu1D4Un77YFlWIUKYjj/WYc6sxbkK1K14Xj1d/qUcy1+CliiRohp/WCepcjx+hVpl54DCeDdMIADXV+7ZqL/mnJ5uh35Iss3TWWUQMi0x72urswM3LItxw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dd1459f-0217-4edc-5fa0-08df5b83efb3
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:50:33.1490 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QjOnaaZBFWgFSaIOdUtTgXabf0uUuTaX/ppHuG7Kw7SblZvQaL6k3o9ibPN9CMhMsmu+OIP2XIrGNCo3ogS5jQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR03MB565946
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX8eRZaN+DrtyD
 QCLf6htcrBVHVJQEytqpktpIZd8CzQiZssoUg8wVth/OFLcsNeiF96WwyEC0sYsPvwt71KsLc+3
 w16njizxhtbosiB12j8dwQUq2hHW4jeZZ197oZfxgC37fz7HsXIf
X-Proofpoint-ORIG-GUID: OM18hPkA9YpHNJN0eSci2vj9uDa5NBBH
X-Proofpoint-GUID: OM18hPkA9YpHNJN0eSci2vj9uDa5NBBH
X-Authority-Analysis: v=2.4 cv=KMnPn1Fo c=1 sm=1 tr=0 ts=6b22a53c cx=c_pps
 a=hqw49duEbq/Dm1LMQehLaw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=IpJZQVW2AAAA:8 a=o0tZnK2-pgKSbxwB8zkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX+WPbktWNkvR1
 suiegw/hwxXNYArYwBtJbGsbz8mLuedAASHoBXcsi4Si7RTkkVCG/Npt0vvYXRrp/Rq/yiJr6N7
 LAn5DpSNghuLmAfGyLrGqSdzOO8zaZg8arRV5mfW9iP49yi5kqzpEr/xMD5pHt0RDlmt2MzNiAB
 UiqzcFlGntnn+uwEe+dfyoa3b5wMjNzVIV/JKCHNU+yPUTtfKbCIHCQIiSLf++0p/ToJz25/hjH
 Mt2dEuz4SqrpWBPfyV6qKcI9pEB6ArxQ+3pazFvab95d+kN00w6CX74dz+ZIL++et0KsCwatYgK
 3m8Wys0XC5JW52bcXgrC+QCu8FFFPsATZH74j0VJV7wuCmV327ZOKalNlTEONw+OqhphCIFn9wF
 gdE4EeEpBJWMguqshFY44lCINfdxBLXdIliECVmUwwL3iZ6lME2GszpTdf0ohtzq8ZQ0SvUd3AY
 O/xE2CU4x3tZNjBQ9kA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160059
X-Mailman-Approved-At: Wed, 16 Dec 2026 15:58:22 +0000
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 15:41:30 +0100, Julien Stephan wrote:
> clk_get_rate() returns either a rate in Hz or a negative error code
> encoded in an ulong. "clk dump" prints the value with %lu, so an error
> shows up as a huge bogus rate.
>
> This happens for instance with orphan clocks, i.e. clocks whose parent
> has no provider, clk_get_parent_rate() returns -ENODEV, displayed as:
>
>   18446744073709551597         0        |-- <clk-name>
>
> Use IS_ERR_VALUE() to detect errors and print them as signed integers
> instead:
>
>   -19                  0        |-- <clk-name>
>
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> ---
>  cmd/clk.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/cmd/clk.c b/cmd/clk.c
> index 43be9294676..01be9e26b4a 100644
> --- a/cmd/clk.c
> +++ b/cmd/clk.c
> @@ -9,6 +9,7 @@
>  #include <dm/device.h>
>  #include <dm/root.h>
>  #include <linux/clk-provider.h>
> +#include <linux/err.h>
>  
>  static void show_clks(struct udevice *dev, int depth, int last_flag)
>  {
> @@ -25,7 +26,10 @@ static void show_clks(struct udevice *dev, int depth, int last_flag)
>  		depth++;
>  		rate = clk_get_rate(clkp);
>  
> -		printf(" %-12lu  %8d        ", rate, clkp->enable_count);
> +		if (IS_ERR_VALUE(rate))
> +			printf(" %-12ld  %8d        ", (long)rate, clkp->enable_count);
> +		else
> +			printf(" %-12lu  %8d        ", rate, clkp->enable_count);

IMHO, printing the error code is still odd. I would do it as linux and have it
as 0. So:

rate = clk_get_rate(clkp);
if (IS_ERR_VALUE(rate))
	rate = 0;

printf(...);

- Nuno Sá

>  
>  		for (i = depth; i >= 0; i--) {
>  			is_last = (last_flag >> i) & 1;
>
> -- 
> 2.56.1

