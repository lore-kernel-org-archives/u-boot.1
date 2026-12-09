Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793FA606A6A4
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 15:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GABVqs0u;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o+6DqmGo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EAA9E4057A;
	Wed,  9 Dec 2026 15:32:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mW4ezoQtpI6z; Wed,  9 Dec 2026 15:32:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5FFB440562
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796830322;
	b=EWA7S+DyzD5G/a2NGrwa0Udjb3YSeh9/40rnIso/eDKd3eRMonXRg4dCEPT1qaKTxstw
	 T5bus9FECg1rueNBBfww15TzfX2i/BSkon6Wd+BkpIJZ3GBWnHy6XFaNf2qrsUSyQXnt2
	 qheTCnS+a1zjucZUVvbuG/54HO6RsTB1Oidlr/MJqJuL8zWQh8bN2MBz+a9KUma/B+ggz
	 NKOhVpsKPOEqFlJhImulAUrvJz6UDAkIiDfUmHEbZmSWkPwVthlbXBeml3QYDa0eSzgRc
	 BCHMqRPBorkkgEESlAu1yrQmKyYahXXG1I24iIoIZy7SYCxLzFEyHX3UJAegLUG3d+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796830322;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NTsEdPx0HLsJjMhxc6bD0JAsJ/Gdp+Zhs9MHORY+Bkw=;
	b=qCO0TS3sbazx2bt02cFAbAy5/Yuch0EeUAlxCw36fWo+V54r2scjsxsrtK3DZubarVWd
	 Cgco9T2xaf11tnyp3BpghmdC6SW23js72HwCsdy8FEUpa0MdQ2f8HgZOcIlOkPb7WkKRk
	 7mPXL/650IYqOd7x2y+GVNSWMY39ZJ2xAGY6bwxWZJg6jKZdNm5AjxC29+YOAJgL9Mo3I
	 QI7uggoPUbm1B+qWa3EE0rNxS5vUfgDHvhmUMh9T+5GbSb8AvJJ11mqUmJFKGIJ8IGcOW
	 fhU+immN5NLCVlZ4EQJ9hVimdHn/ukE8WQrPz3oaxAPcXM2DsZ/09RsGUMNZjX50BWg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796830322;
	bh=NTsEdPx0HLsJjMhxc6bD0JAsJ/Gdp+Zhs9MHORY+Bkw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GABVqs0uCWHZ2a87SxSx7dqIfJ+K1EzZEtHG4Tbe63HGveYgCTPhAh/LJOOPRDGRO
	 0HJQgZWtChTUAqhwok5XgObOcwu0NztpnmY8Ek86UZ5N3nKnXpriCuIYUXkqMNiiEI
	 cQmVqr6+Na93rU82aDWP2F15UoWerq8CgEL8Awu64jxmXDApfz8RmcaaNOALVvnJcm
	 AT0PJneME+CQd2rop/gpVvMrlqOpvV0AWgA037iUgrFp0+8phxszViWpF1nUAx1OR1
	 3LU1Qga0/LdrIyjh32rQwqKmfe5N/Bu5ZdD49kCKvofwekpkz6CX5jXgRXWdlPjy2t
	 b5NW5hXgaXClw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5FFB440562;
	Wed,  9 Dec 2026 15:32:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B6D52317
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:32:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A89AC60877
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:32:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6G4ZsSAsdj0S for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 15:32:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 54B69607DC
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::3;
 helo=ph0pr06cu001.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=o+6DqmGo
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 54B69607DC
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NTsEdPx0HLsJjMhxc6bD0JAsJ/Gdp+Zhs9MHORY+Bkw=;
 b=o+6DqmGoi+naRmiNQFZXSj42SMiU8sNk5e++OJUksMRwVSrMXr1mzcklnE5XkqLEs8Knmt0fwk1I0VD1tBIzt5Q6LCxAOa4fUOgFc0KIVGqdRWoDT9SbQ9W/uhBi4h/4lt/GskN1KqPH6W5NOe87FaEeRckxCJUrMHqcR2731HI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by CY8PR12MB7588.namprd12.prod.outlook.com (2603:10b6:930:9b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 15:31:50 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:31:50 +0000
Message-ID: <e144ca1e-2073-4182-9c64-b6cb729a0df7@amd.com>
Date: Wed, 9 Dec 2026 16:31:49 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] riscv: dts: mbv: Add BRAM and ethernet device nodes
To: Padmarao Begari <padmarao.begari@amd.com>, u-boot@lists.u-boot-project.org
Cc: git@amd.com
References: <20261126102900.263559-1-padmarao.begari@amd.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <20261126102900.263559-1-padmarao.begari@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0075.namprd03.prod.outlook.com
 (2603:10b6:a03:331::20) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|CY8PR12MB7588:EE_
X-MS-Office365-Filtering-Correlation-Id: 21ba31dc-2a68-4f9a-75b4-08df56098b75
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: OsekLQFaXgZGBBOrX6mdLj4Ta2d7I8vAn7omyqJxsc7X/t+lZZLYoOKAb+e/Z9V2YLzfXdSLBOkgtz2NL5YdPzoAmg4QJh/RQrfWeND4NiH27VViqEiViVtty6M/HM0+IGiUonl9kMFPBHCEBcEQeWmQtCqy58B6DWT3P+/LiV+X5+lQ0i5jyERamxqv+M9r6fqlIPvdSNpirkf7B0ooVukK87bAUiVCT0f4B+fQh66IcdCuajKpFJLWGVRZn1AFV2y3LL2o1tB8YW3f+Ov/AcyfguRRV9Eob/y01e1Y6jHGrnN5E8a/wMHVVfpe5MdpxyUoaIcu/1ty9puG/ZHq9r4z2ksgfkb9UQvK8yj6OyAFmgjiIUCE5+QCrDloNq45buCWhn6ZohD1Iq1CpXTUPIawK5odVwW/ehjHdui3woeLpKDEaFVhE5Jof8v4CLLYVU7tvPlhx/LdAnf+H0dEJ4zUSH1vaImKIkwN5m1C/auQUFyy0BKCUMD4JLsClDssw7bE0m7X1TXZj1+W2Uu1TKGPrCpPuYU6zZJX4OYdYCLNwZcMxCdPTxtCxHSpM16T2siZlCJ13OJUCZ5xVbCi+iedCRO2PRfe6EWJvQDuWLBzZrQIH0bf2+7UuqjjAMbbxP010n3qaHaAWl6X/u/bssI7S3DJIildBmJLCC19BvE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MDZ3RlhUWmZVQ09yREtXQkNDU1Axd0o3Y3NiVlRrd01KZDZmK3F6ZFNmempr?=
 =?utf-8?B?V0QzSWxUcWhIMVdTLzUrMGlmYnZ5QmJ5UkVWUTY4dEtFTEtkMTNPc1JieG1z?=
 =?utf-8?B?NnJ0QndrY1R0czlBdzhpN2orSlhJR0FJNTJQRXZpRzdnVmU4Z3Fjb2lyUFpl?=
 =?utf-8?B?Y0FoV0toNDU3dmxyOE9yckdQRWhoUVJVUFhVdEdxWDJsS1JlZWVDQkliWjAw?=
 =?utf-8?B?VVhaeWxRanVZT0NlVUlDbUF3ZDVRc2FSU1ZSYXg2c1Y1N3lQbC9lZXZPelJx?=
 =?utf-8?B?RHA4WnZZTG9CVlUyVWFPVEdoVmlXbU16YU8rbU01cjRVNUNuRmV6K3FkQ2RG?=
 =?utf-8?B?S05oeXlreXgrQlpnMFlyZnVuQ3ZvL0FrWmhyL0kwSkd2RVRHNHl1YXZpNEZn?=
 =?utf-8?B?encwT2FLeGNKRE5tU0s4UUNuc3BPWTdINmVWUFlFMnRjaW83d1orakJvYnhY?=
 =?utf-8?B?cWwyWkJLTi8vbXhGZVA4eHVwQ3grOXBRK2laVmRZTWhtbDNVZ3FkZnhZUjhH?=
 =?utf-8?B?alRkaW1oeWVuamxRZWV6TXdWVUdRajlVa2JjdHFLMmRIdWlFUGx3cTc5dDFK?=
 =?utf-8?B?VElrVXJZQk1XR3lrVFZPdVBEQitYckd0SVBDa1ZqZ2FEemtSY08xU3hHTVZ5?=
 =?utf-8?B?Y21CcUx2blowWnVqSGEyMFdsWGxxaUViWWM4NFRXNzVMMnVVSXB1VXFPNm94?=
 =?utf-8?B?Vm9tQldEUEMyM01GNGJwLzBwdy9hclVBUWtveXlKY2FIcmg2U1RGbFdLdmFC?=
 =?utf-8?B?MTJNZWtjMmJvL1dsUTlML09TMW5vMGN3WnlnOWhwVmkxcjIyT1M4RjJSTFh2?=
 =?utf-8?B?eDBjMmRSclI4aC9WOW1YL1RNNWo0UDlBamlhQmxkamRaVktIYjUrS2gxSGhG?=
 =?utf-8?B?OVRydE9WcllFUi9qenNwT09KOGFOeXhWU2l5QytqSVQ1dW5xdy9pVHcrbzQ4?=
 =?utf-8?B?aDkvYUQwcUhESnV3Z05nTGkyQU5GcHRabndGcTQyb05nY0hVT04rbmpOak9K?=
 =?utf-8?B?S1RHQkQwRGYzQU53ZlkyNTBHNnZVK3Jrc3FMMjl4S1RIUjlHL09OSk5nOUpI?=
 =?utf-8?B?RFVncW5qKzZVNVUyVnhUU0hOZ0hFTEJzZDJic3hVUVFSMjNlckYyMDJaeVpv?=
 =?utf-8?B?a25sdFA0eHZ4WWk4UExraWJPdmNidEpXMXlMd3AxT0J0N28zdVRFYWhRdHoz?=
 =?utf-8?B?ejl0Zy9sZDlQdEFManJsS1ZBZXJkSDlRWWJTMUJZaU9VeGJiWnJoa0h4K1pl?=
 =?utf-8?B?NE95ZnlyNkNQSUJzQzN1SlBFYWdpZE9ZTU1Fem9YTkxydzh2Rjk1VmhsakVt?=
 =?utf-8?B?MTRBNG1GWlNwc0VlSUhRdFdlYVQzRm5sUHVVVXdHREpTWm9IcGQ0cHFmTWN0?=
 =?utf-8?B?S1g5aXZsYWZKTjYzK1RWVVRJUjZkcW8rYzlCdmxzcEVXRzVjdWw1bjBsYjRC?=
 =?utf-8?B?U2dFUTkzVDNuUTUzTE9qMXhlb1FpbzllLzAvcEQybEZKdVRZNDRHbjVYNnpE?=
 =?utf-8?B?YlNEUmpMNE1WdkVuYUE3cHQ1QkJoYkpIQVUvbnpuTkZ0RXRFbHBqK05adGxv?=
 =?utf-8?B?NURpOGlLMWt0RlhoaG9sb09NNzgrMFBuQ3pDUUhJTUhjeHE4Z3o3ajRoTWhH?=
 =?utf-8?B?SVR1Q3BnUDQ0aFFndGxxTk56R3gyUlJkQmRvTGtkeTVJUFQxREdGSGdrb0hN?=
 =?utf-8?B?RnJXdXZrcDg1eEVSRnBzNXpiR3owbVh3VG85NzkzYnNQdFlnY2l2QUc5S2JM?=
 =?utf-8?B?cUZ5TzVkSTlFMTh2VmRYbWlacU9iRGl5cjhWMDZ3UEtRVGJWTmRXTzRiVEly?=
 =?utf-8?B?cW5zbFVtRjVrL2hWU3BpWXl5aUFwaHRxL2NxWldmTlJBOVltbmNMZmVNdDFB?=
 =?utf-8?B?Rmc0MTBncG1OejJoRHFCcnIzL3JaSUtLTVdHS3Radi95SFpWdUdYdmpUUmtr?=
 =?utf-8?B?MlMrM3h2dWV1NWNrUlRHaUVXVWFGakNERjg1SlVBMCt5WDNGSklnWXhZVmE4?=
 =?utf-8?B?emdRNy9PMWxvNkhoRS9pRzZDQTh5QzZoZXcxWVhxM0hWUTRURlp2T2Q0bXBm?=
 =?utf-8?B?M3BxSldvbEVJYWU5cWhOYnprTzI0c1Qwb2wrbGtMeERYRG00VU93M2MzSWdE?=
 =?utf-8?B?eFBlVUlIVXk0U0Zrekoxd0tCelN0ZlRVWWdzaVJEOEJCMFY0elNiNkNQWTBS?=
 =?utf-8?B?TTIxRDFVelZBZWZlYjNzd1RHbHQ3T1J3czZSRHhNSzhxK0RaZUFiZEgyWkdo?=
 =?utf-8?B?cVdZcCtvL043Ti9LWXU4S2NvWDc3TXJ6cnN2NlptbnVnN3UybXhNMHlSeXBh?=
 =?utf-8?B?S2dHTEdHSlZnOTkzSXZjMEdSVnFqUDc3c3FXVGJWbUJRRkh4eko0UT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21ba31dc-2a68-4f9a-75b4-08df56098b75
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:31:50.5439 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IgyfkjhTWIl955FK1qtsfi/WnvrpfmBhjZ2bnSZcebbvsaIrzeLG3APiIA4Efw/E
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7588
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/26/26 11:28, Padmarao Begari wrote:
> This series adds device tree nodes for the AMD MicroBlaze V (MB-V)
> platform that are already modeled in the QEMU amd-microblaze-v-generic
> machine.
> 
> Patch 1 adds the LMB BRAM region at address 0x0 (128KB) as an
> mmio-sram node.
> 
> Patch 2 adds the AXI EthernetLite (0x40e00000) and the AXI Ethernet
> (0x40c00000) with its AXI DMA (0x41e00000).
> 
> Both the 32-bit and 64-bit MB-V device trees are updated.
> 
> Padmarao Begari (2):
>    riscv: dts: mbv: Add BRAM device node
>    riscv: dts: mbv: Add device node for ethernets
> 
>   arch/riscv/dts/xilinx-mbv32.dts | 63 +++++++++++++++++++++++++++++++++
>   arch/riscv/dts/xilinx-mbv64.dts | 63 +++++++++++++++++++++++++++++++++
>   2 files changed, 126 insertions(+)
> 

Applied.
M
