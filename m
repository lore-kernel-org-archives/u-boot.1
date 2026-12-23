Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168BA606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 14:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LlwYe1NQ;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aXiykDIK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E91BC80E6F;
	Wed, 23 Dec 2026 14:11:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4CuNKa6bSRmb; Wed, 23 Dec 2026 14:11:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 36EB3809E9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035098;
	b=OW/C+j/bM/AZQcU9eCte4r8izHwCaEM+A8ankbS3dfDb37mR2M7XU9ggTEWnJUY04Y1u
	 oN9w7A9yWgTIzhs5irE8sBv8XrMOYXsV+BYfdsEvaCscNJ22Z0VMT081Y6/FIuVb1Jap3
	 J96zwVMilR4wqkt64IydAHwzEWKktxRnks7SX4djfSAHs2sMxZLQOpVoVlkbF/gnV39/L
	 iRvAOp/BzULJBSi4pVlW1qzmdz+R3Nv4med0Xd4lc5rCs6u3KlqtSIq2+WgzmoddIu2TJ
	 qbo65Livu759XCR65eRYg+j7hFVjMEUEwYLMK9QonL4SVRn8YDDnlgSdhIuuaUz0BIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035098;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pblEPCBfTkr7DhTVEWXH6M2BhTDOD9bblQI7tG/UMno=;
	b=UFz4hb3ofeCbcvdAnP7yoFmn9dQ1FVdENN8RuaLVTIzXOOz9gKwq/4sPmJb0X+9hjgHt
	 1Gfzs3h6vG/7yc9aE8+Pt0tCA4jYc0gNzpC6128r8WGJdl1m+Z3LnbsDxPkdoItokIECq
	 k3CKSucYOX2RvyA1hrxTfjWkqLkWelqX7iFdh8sTtlzY48bdRVBlvN50u7IwAUbtJ3Xgj
	 WeNsG/sNQGKgXHjs6DA3qU8+ukZUv3NPXFUo2DZBvLgQzqop5crZ+HomAAdZnNQCUZnad
	 k0s0xIMxDZhYO6HCpD0FzeXXt4bDdoArNs56S9yBKoxEL+2ML4DFhwguQXUIotvUA5A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798035098;
	bh=pblEPCBfTkr7DhTVEWXH6M2BhTDOD9bblQI7tG/UMno=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LlwYe1NQvvYBgtloKNIzlNtPQ/4avjSO0DPckoR6N5yKR91kHa4NtI3bt4rNMJkVU
	 AOOdBdAJsKRLu5reQ8OxwjypChfxLYTjd2F6mKzISfq7gSl5pAXcF/NCnN13rf1AvY
	 QX68RIjKgFWoS/i4U2nbzrHxeDwC3FpdvH+KCd1CMt2XbATr0HrXtLLS2Qd8LKIvNs
	 gygHwWooJ+IhnwWU3vXw+vVk7EejcNsPKDjspjtMEsRuVMYYmz8LoYbuBYslwmuG9K
	 X3jxJCAPGf03mFh0TL3dh5IMHKMyQ2KaXDuSRIB9qKcVNJifTlWJyist3OfJiw/xDm
	 ndf0KYDq5L40w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 36EB3809E9;
	Wed, 23 Dec 2026 14:11:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8030BD3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:11:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 654A6403D9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:11:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pmixPcEsFWqB for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 14:11:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BB37240198
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=aXiykDIK
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BB37240198
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:11:35 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so1086433f8f.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 06:11:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798035093; x=1798639893;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pblEPCBfTkr7DhTVEWXH6M2BhTDOD9bblQI7tG/UMno=;
 b=aXiykDIKUeT9MOq2OGfvpwhwSbqR3jCGhSveU/xObTlLK1o12DWhvd4H6EJt5EDkpm
 lOSJBXWWrt3AK+5j3EdXD4FHxV0bJH/dTMmRK6rP/W0fbu168T7taxMfpr0Ty195s7jZ
 NJRZ5qT6pd4egxTTuOqAzEoy72pXi/wjwRg7vGMu18fH35S7OD0mZdoeExpK9uQln3uQ
 ThG9xJP5WGV+hGsPeLpPUKYWdyfJ0Lu1kr9Mwj77z9rKCzIDkhMmjwh/IV/AR9Ek4Z5o
 XQYs8Vms7dfOe754yy9vOpb1TyK33VjjMNkmHz8TZiDVx+wcDZTJq3x9eCJf3eiCRhJ0
 GCgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798035093; x=1798639893;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pblEPCBfTkr7DhTVEWXH6M2BhTDOD9bblQI7tG/UMno=;
 b=BDCIIe2FVgav+0KLm+RWW4dTo4cX5zentZsn0eNhiWuM6w6Lz5eW4LNzrcjZZ/F8eH
 SKJMMU2naaPc1k9QkeTyANqjJvFQHVL7RL/rcTIoQEgGM4npMwi1GdCq2b2i19viM6sL
 pUBVB1iaRcSxBsuw+sXkvFFdUoZ5zNAFRz/uT4eYjeZXcfWfUC3LS/ckqsPUN9e2GZ/I
 ft9XMAg+oF856HJr7LbpRdWiXK4cNkBrH7ElJeQWTboVvuANiMPTzHBWNlRwDJiiuP4v
 MdIkbcRC6TVt4cX3yl2+z4fQIwmfuvIPZJpTKh+Vrb95LqojymtoNrSmuVuwOoD1eApf
 E/ng==
X-Forwarded-Encrypted: i=1;
 AL+hErH630g2JIZb4xClteJFUCGN9/ifEYN7dxwv5oGlGtQsI5n/w0Z5FoovFqtltgMZxmyj93j25Z0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEnJaL7XL4jvBWFdcK3tX2JldYskv/KP+4ayrYfIGDioMDHOlwP
 oA4rT86UpFk0YOevhze9WjxMIq9Jol3F7f2piDJx/PpyJdlQ0mixeBMtUKRpnqluSEEcREZEonD
 mROCnvGA=
X-Gm-Gg: AZFdTZe+ifmRspmnTntyjQ//L2QFUugmbQgvvXNEYp7z0lSHWyvVWwptiCcfcHOuaXf
 iTJuIE36S+ku3mK2wZ2bVzbC352OAeVXRSzGB/HrjfiH+5b/zPEGYacWe8zbLaxJjFov3wsgeaw
 evnAMaUQ2xPEmcUrx/ouNSJZkTQOMRtj6CXLiFEGWwbyr2n59eM7Ae2guUwd16BjqAis6G4pWoh
 7fYewyprIq/PZzJjWSe0KekP3/kc5Jv4330W54ydMSLC9AsOTyXt1PedXiyqDC8VEvU6Z3/55v8
 6tnjusl88HpmqFEN45Rx21PEIiPwFnEKuHuviTBoDr04ND3coaRGB8yXbidNsTQmJSAZIHHlC/Y
 7/1rgsdp/HI8RkCgwRpGavu1jG+n5CxSGZOckhOGULWKekVXOtcIXtVgiuih6IBbwqWUhhvzqnn
 Wf1fU1dTxssoGkgpKdXQyX9alt6Nz4USJHo/OaT5uZ9he31MhIYr5Ex7J1tkn1L/XGAUAsggCsd
 /lyaBaArOSbW5JXUUxe2T1LnzvVI1B5QLmr29WyZUoDVReF0KVaKpejKbBTO349vLAHU6hRvG9S
 XGeLjzWmf4xbHIVnNgCNb8OcP33GWWH88dfdHChWKjITbSpe1o2F6l8xvjWSsnk8WarqtJex75a
 jSnJLuVQgG29pKLLi+PnjosCAyb3g/ySZKyB8f2pVSRhg7X5Rmu9iFpI8/59EVyQiYeu7G3VS+G
 nRDBSS1kOmdN+3z3iPAtDqCAB4k4j3dmuRNg==
X-Received: by 2002:a05:6000:24ca:b0:4a8:647c:f965 with SMTP id
 ffacd0b85a97d-4effe7bd1edmr9687351f8f.41.1798035092758; 
 Wed, 23 Dec 2026 06:11:32 -0800 (PST)
Received: from ?IPV6:2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb?
 (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e2bfac3sm5953901f8f.39.2026.12.23.06.11.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 06:11:32 -0800 (PST)
Message-ID: <84bfdf35-00c9-431f-8654-f38e34785766@baylibre.com>
Date: Wed, 23 Dec 2026 15:11:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/8] env: flash: Factor out the flag update of
 env_flash_load()
To: Marek Vasut <marek.vasut@mailbox.org>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-6-65d35a7f7e67@baylibre.com>
 <872e1664-dd90-41ff-bcb6-dd881b06400f@mailbox.org>
Content-Language: en-US, fr
From: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Autocrypt: addr=clegoffic@baylibre.com; keydata=
 xjMEafx9bxYJKwYBBAHaRw8BAQdAtc85GIwDXLz0rh9thWXC80Lji0otVDVncXT4qaS4j1fN
 K0Nsw6ltZW50IExlIEdvZmZpYyA8Y2xlZ29mZmljQGJheWxpYnJlLmNvbT7ClgQTFgoAPhYh
 BJjMiHuM4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsDBQkJZgGABQsJCAcCBhUKCQgLAgQWAgMB
 Ah4BAheAAAoJEH6EW4KtCh6Tt+sA/jVC35rY1npFlOy7YnncTdrID8Qf855JA78IzXgvzpGp
 AP9FkuuT80m66PP3DvgYX9kVnG17mSDKO0+v2W18v6ZgCM44BGn8fW8SCisGAQQBl1UBBQEB
 B0DMwF4u//aQyzsFlO8rPJ/cqsAuPH80IeIA3HOEo5mlVgMBCAfCfgQYFgoAJhYhBJjMiHuM
 4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsMBQkJZgGAAAoJEH6EW4KtCh6TdSgBAMDS0MiWCivt
 LjzZc9bs+P/xdXywUjDKq3lpQGJ6vZ0GAP9vI6DnN7vwVK6jt6/+0aBGkog5Ura9+WwRFEdM
 vLfPDQ==
In-Reply-To: <872e1664-dd90-41ff-bcb6-dd881b06400f@mailbox.org>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 8:58 PM, Marek Vasut wrote:
> On 12/18/26 10:47 AM, Clément Le Goffic wrote:
>> env_flash_load() unprotects a sector, writes one flag byte and protects
>> it again in two places, without checking the unprotect or the write.
>> Move that into env_flash_set_flag(), which skips the write when the
>> unprotect fails and prints the flash error when the write fails.
>>
>> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
>> ---
>>   env/flash.c | 33 +++++++++++++++++++--------------
>>   1 file changed, 19 insertions(+), 14 deletions(-)
>>
>> diff --git a/env/flash.c b/env/flash.c
>> index fbb66ac2a4e7..2340926b07a5 100644
>> --- a/env/flash.c
>> +++ b/env/flash.c
>> @@ -252,6 +252,23 @@ done:
>>   }
>>   #endif /* CMD_SAVEENV */
>>   +#ifdef LOADENV
>> +static void env_flash_set_flag(env_t *env, char value)
>> +{
>> +    ulong    addr = (ulong)env;
>> +    ulong    end = addr + CONFIG_ENV_SECT_SIZE - 1;
>> +    int    rc;
>> +
>> +    if (!flash_sect_protect(0, addr, end)) {
>> +        rc = flash_write(&value, (ulong)&env->flags, sizeof(value));
>> +        if (rc)
>> +            flash_perror(rc);
>> +    }
>> +
>> +    flash_sect_protect(1, addr, end);
>> +}
> Why not add proper error handling here, rc = flash_sect_protect(); if (rc != 0) ... ?

Ack

Thanks
