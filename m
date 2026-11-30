Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173C0606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 19:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=d2dQ21CW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TYj6htcK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CBAC5406EF;
	Mon, 30 Nov 2026 19:12:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gLJy6xJVm8PS; Mon, 30 Nov 2026 19:12:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F11E7406E8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796065951;
	b=RYGSdJKRzk6i765o9Mp1Y0ydKEaOFUpNJqnflnTl2ZFm3sZlvMpCRsLvTZEd23WnoXdf
	 q0RCw8yG5YkkCEC6ZLE38KPwxC/1OnktAGLTlp/2cPz9ymkJn3dl1oGgqkfhvUYs5RCUQ
	 0w0fqMtJYVGb5DRJjCvOR3Yea5L5lYuC6yA/vA59Dhb+tACDioO1Smu9iD9kKdDTbdZq1
	 cKvYIOgKt7d80QIrXDm57D86lgt3xoT4t/XWBqwL2EaqX/eddvv/Q6y5DuobvIRHEJpC1
	 qd4gTZSQpilkfpvR3y2Oqweaa9cOMHwYI31dFvukFpF8QsWk94pW3QAvASA4Ylk6/4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796065951;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Date:From:To:CC:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HjhPQk4DmC4hwg3cu678elKuI/weX0B9x4rzzmACuBY=;
	b=kDrkiCmXTCH7QqWAo/dPT0xXimwAzbbkyxinv2y8Yvj2FA98YHjXxFXCyUQVSZCjjSRR
	 unTBn6y2vFIkb7PgHjyBKrzKMJM/MXnXXrCY0R8oDC0gRriieqye4AzEMymlD/hePlA06
	 Dc7uw4ha1PjUR1X5267UQztjr2uuwABgMu37x8orTsHc7YtC6Br3z0+OusOQ15e0xY/Zg
	 1OP33Ljfjy5RdpvPrv9M7skKz8qHq9e64/dGjkEvL4pmzwInmVGZHm6UUJicIiEp+TFxc
	 fL/SKIF1m1tBz3po3es99dKNpvJovuEgSoA5d6kfgUjS4AfvKyuRR5fzRVZ4i4jNYUg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TYj6htcK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796065951;
	bh=HjhPQk4DmC4hwg3cu678elKuI/weX0B9x4rzzmACuBY=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d2dQ21CWIduw5qPxVdB9NhC7K2DSyU2nc77ELZ15LuVZ/h8r6QXucIz1PR7J54dRD
	 qAARcZY38IC2nIAwTR1iGdh+RGr6OWh/+J5/6t2g1zs4Unz0BFlmhCKxMfYMDPuovR
	 Q5cfh5SkTrVXhSx43pLbEsJxZ7bjhgwRIWrMDmRc/1lQr0veMOBiRhm46Ybd8hpH/n
	 PZBtjk11FQJZYs/X9TkIrBvlyd4bpC+k5/EI3NpFSUuBau16BiWTJexEeXuL8Ey1Vv
	 MM6I8CMe5QQRz/Bkk7AV3JmouXI9S5KR+5o6JE1xeafZz6edkTk9D8EIl+UzdMwSzy
	 sFXq1uyZ16qSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F11E7406E8;
	Mon, 30 Nov 2026 19:12:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 344F6373
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 19:12:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1CC11406E8
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 19:12:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HMdRkkbguWBA for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 19:12:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7B605405E8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::15"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::15; helo=mta1.migadu.com;
 envelope-from=bradley.morgan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=TYj6htcK
Received: from mta1.migadu.com (out-21.mta1.migadu.com
 [IPv6:2001:41d0:203:375::15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7B605405E8
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 19:12:23 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=dD8zQON/h6Q1AGrvg7J2yXKjYoRh46xCkDUk2NX5RGQ=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796065938; v=1; x=1796670738;
 b=TYj6htcKjD/amixA2A3LLIYXw77ILcdSPIRLvOrbMrmTmcCEsJs0MGqJsdGvbit5Oqdx3S5r
 HyVphKuwdLSd4e2Q1loiBPWdiViVD2kKFdS5MoWIrTxf7W6DvFDTNOC4oENVfT0D02su/67Z6UE
 noT0eS4kN9h+datqiIm00wQk=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id 55b3d8b64321d3ae;
 Mon, 30 Nov 2026 19:12:13 +0000
X-Mizu-Trace-ID: 55b3d8b64321d3ae
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 19:12:10 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Jaeyeong Lee <lee@jaeyeong.cc>, u-boot@lists.u-boot-project.org
CC: Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH] powerpc: mpc8xx: remove unused I2C DPRAM definitions
In-Reply-To: <678964fd-978d-4e48-ac1b-cde5ad77e8d6@kernel.org>
References: <179585333468.377168.5944554103549100837@jaeyeong.cc>
 <678964fd-978d-4e48-ac1b-cde5ad77e8d6@kernel.org>
Message-ID: <08586F97-7D13-48BB-A200-D498941BE114@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30 November 2026 18:59:21 GMT, "Christophe Leroy (CS GROUP)"
<chleroy@kernel.org> wrote:
>
>
>Le 28/11/2026 à 09:08, Jaeyeong Lee a écrit :
>> [Vous ne recevez pas souvent de courriers de lee@jaeyeong.cc. Découvrez
>pourquoi ceci est important à
>https://aka.ms/LearnAboutSenderIdentification ]
>> 
>> CPM_I2C_BASE lost its last user when the MPC8xx I2C driver was removed.
>> 
>> BD_IIC_START has had no users since the MBX boards were removed.
>> 
>> Remove both stale DPRAM definitions.
>> 
>> Suggested-by: Christophe Leroy <chleroy@kernel.org>
>> Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
>
>I think it would be more usefull if you tell exactly which commits removed
>stuff, in case you respin this patch.
>
>Regardless,
>
>Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

Thx, will apply both soon.

>
>> ---
>>   arch/powerpc/include/asm/cpm_8xx.h | 3 ---
>>   1 file changed, 3 deletions(-)
>> 
>> diff --git a/arch/powerpc/include/asm/cpm_8xx.h
>b/arch/powerpc/include/asm/cpm_8xx.h
>> index 98476cdf..6a7fded0 100644
>> --- a/arch/powerpc/include/asm/cpm_8xx.h
>> +++ b/arch/powerpc/include/asm/cpm_8xx.h
>> @@ -52,7 +52,6 @@
>>    * DPRAM defines and allocation functions
>>    */
>>   #define CPM_SERIAL_BASE                0x0800
>> -#define CPM_I2C_BASE           0x0820
>>   #define CPM_SPI_BASE           0x0840
>>   #define CPM_FEC_BASE           0x0860
>>   #define CPM_SERIAL2_BASE       0x08E0
>> @@ -60,8 +59,6 @@
>>   #define CPM_POST_BASE          0x0980
>>   #define CPM_WLKBD_BASE         0x0a00
>> 
>> -#define BD_IIC_START   ((uint) 0x0400) /* <- please use CPM_I2C_BASE !!
>*/
>> -
>>   /* Export the base address of the communication processor registers
>>    * and dual port ram.
>>    */
>> --
>> 2.43.0
>> 
>> 
>
>

--- Thanks!
