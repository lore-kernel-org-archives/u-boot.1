Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4499606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 03:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Tu1zyQQn;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=OFTaLn4O
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1B58406B0;
	Thu, 31 Dec 2026 03:55:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hqa01e4YqbU2; Thu, 31 Dec 2026 03:55:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 46A36406A8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798689316;
	b=R52Hyjrp9cXOATRhhwG+N6cca1si4bFzRPmt1wNWdqLsbWL3pQ8jVDqGq4zc9UWpcoLC
	 2LM3dIKcWKqJ+/OA/5iBje4yAayVZXGGzZBoBhKAQUPLfJtTCUW5gPpGG6gHa932zba1/
	 PGH6CaauFaygvzjQMhZzW+o3eWwhnn/pVFr5BTl/U6fbBaLF+JCdFgj52d8MBHhX+ZaNu
	 70E2sOA4qNR4SjR07kRAH3TBN2d4NeDrznKtj7rt68cuqvXvRUJpCs/utuQhVSVmL6E/V
	 LVrdURXeBTlyoFZO8Zm4QVOST1VDQMzp8XlOgxa1I1QD+dNanVtszacvxExXcTSDmuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689316;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QV7RS1BZm80jDfMYaVA7+xrpkmBXVuuW7R4mv1qkCP8=;
	b=hRcy+6GtQ6A91UMvgLdJNij09y7P1A61u4tIfQPSaubMZq0V7RwboT8mh2hhku+4CLjR
	 6xgycicuWv7Cr+xp3canfkuyZSZx4GdTqbmORUtvdYqh6jvGI56GoY3tGRH/gV/0WjZVK
	 WdtZjT26x07ZN1o5W20rnpLNKIy4+6GS6Gl1T1bieE9YTcFIvuyXWa4rWsNHfiMkG/HXX
	 e3T0C8Lik6sCY9g1XPSWl4rGaYJnpocqXn6p/DRFZ45Vo+RvrwE9QGhASz2S05cO20A36
	 QBgviaZsmjWb/k91XBIsVg3Du/CpABTh4QIgK7CLieFVynQwHxGr6pGNzjxYDa2kwsw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798689316;
	bh=QV7RS1BZm80jDfMYaVA7+xrpkmBXVuuW7R4mv1qkCP8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Tu1zyQQnecB8b0J+FtkGeelxOpSC3/h53fWt0ZncKRvDJyeW4JcL/fXr4dQzgM4vn
	 XmJhqb7NEQpINzKbcW/7YwSdtIPIktX2Ec17ErzrdRKxhxWQg+D1TZWXmJkAN+dGQZ
	 WKV4XjdVJC3fcK/j8YO/ZylVddUP8nuMTSnNsL+UEdYgoPQLfAoNytCg62e6rqpWAR
	 y/Oyw+JUTGLolFztrg56N5JuR3KfTctlH0MlqWqtUayFx1HN4BZFCaisa7cCKbLzWp
	 9uRI0ThaxX12fkcwQapSbdk1IkRaGplabIQp5h/Oc2j4J7sn3fjXQbonMR+G7Cdmq+
	 lQnCxSM5rWz1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 46A36406A8;
	Thu, 31 Dec 2026 03:55:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6439A3D9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 49ABA40149
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Um_h3ZI2QL14 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 03:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5E9DE4007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::202"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::202; helo=mout-p-202.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=OFTaLn4O
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org
 [IPv6:2001:67c:2050:0:465::202])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5E9DE4007C
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:45 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4k0CkV4gb2zMlq1;
 Thu, 31 Dec 2026 04:54:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798689282;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QV7RS1BZm80jDfMYaVA7+xrpkmBXVuuW7R4mv1qkCP8=;
 b=OFTaLn4Ok1oCh38QKJtmtT730zmephmcb17mDMN7fvX3noj0SkRY8pNdoK0BjwTgoXDZCS
 GSMhxWfMLfdoM0mx1e8cSbq0aFwF1EjDS7cHA1ewc+UbcjXslbcoSgO9OM9VfBw8LpwUqz
 WEIao6XTYHjNanGengLe0NHRxtExldDYrJXr2hrACBgbAQS6tv8IXsxSAxmelohHu0a6FA
 czo4vaRHsMmVmDzXZLu2yqiqAaKt9ku44SqbSxmfB47c6skPwCfQDGpubjxIJNT5h/voFK
 Ky1SLTNYRhOWKOPHR11dHYixsXambEXNr0CD476buBFUgHH6penngGnM9aAESw==
Message-ID: <60e965c2-45d5-45ad-a55d-671f45c143d7@mailbox.org>
Date: Wed, 30 Dec 2026 12:25:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/2] arm: bootm: fix BOOTM_OPTEE build without
 ARMV7_NONSEC
To: Aristo Chen <aristo.chen@canonical.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
References: <20261230022621.1522832-1-aristo.chen@canonical.com>
 <20261230022621.1522832-2-aristo.chen@canonical.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261230022621.1522832-2-aristo.chen@canonical.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 973fc56a3204c0e5239
X-MBO-RS-META: y55p8d61t67qfaykj9azwy6o9r4j1hym
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 3:25 AM, Aristo Chen wrote:
> A 32-bit ARM board that enables CONFIG_BOOTM_OPTEE without
> CONFIG_ARMV7_NONSEC fails to build:
> 
>    arch/arm/lib/bootm.c: In function 'boot_jump_linux':
>    arch/arm/lib/bootm.c:348:17: error: implicit declaration of function
>    'boot_jump_linux_via_optee' [-Werror=implicit-function-declaration]
> 
> In an SPL with CONFIG_SPL_OS_BOOT, the call in arch/arm/lib/spl.c fails
> in the same way. CONFIG_ARMV7_NONSEC depends on
> CONFIG_CPU_V7_HAS_NONSEC, so a 32-bit ARM platform that does not select
> that symbol, for example i.MX6, cannot build with CONFIG_BOOTM_OPTEE at
> all.
Is there any in-tree MX6 port that is affected by this, or is that some 
new/out-of-tree MX6 port that is affected ? Does the port select 
CONFIG_ARMV7_NONSEC ? If not, should it ?
