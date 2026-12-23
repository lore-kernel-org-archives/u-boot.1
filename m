Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E852F606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 14:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EMOtTxtN;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ch5cxb9N
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C0C7840B0A;
	Wed, 23 Dec 2026 14:11:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RxcPOROhQTpY; Wed, 23 Dec 2026 14:11:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D046D40B10
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035111;
	b=XcM/97CBc9Tr9f4kjLPyyfYqHsKbX7EbelaMfbLTbGRHoKBz/wpTq+23s6Iv8D3mvPba
	 Lpz+yvwFFkoBjUvAFXagStdkZMwrErBsyNnLk6bZKuvCwOaSF5d6IkkfBZIQ2FGoC9TLt
	 AWfO6EbZC8aSQKSUbSrU7lF8xRp5suAvgroKtropCBnvfnn5sXJZXA6+DZCh3M07WVsff
	 WooXaa2rhJvv3N3mcXrLZkA5SZF34u4ETJJNaI8efnKvLU06nfhi1C5E+n8YLw4Fhv2xc
	 OuhoxoPwqpZ3Z17Yal/MwLSH+/LaNBrpIAbDWz3Ab0J4Yu90ljrlzbfi24X7UqHg9XA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035111;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=uqyXfDBU+JPPHSwHHrJuytrNkOBtC/P+QJ6pIG0u2f4=;
	b=E+pjFa6CKnwcrhtgAwp1MWU5+tujJle5o7MiYhiyNqOe1bghemzM8pUyzJ5r+c1ZtJ23
	 OJscAEndFP2z8vmAMgMhbQCi66YfWU2BPDj2MO2iVvOe/uvZl5L7Vk2Q6vUSeYmtAfEUU
	 7k0yeJhuyjDnbwEGN5zRM81RG1Z7hA4M96O+hLvAblOMLLQfK7Qa4zB1ag2ngfCFkHliL
	 7Nd0Rib/7WYi0cEsUCEjpdD+k6V6Su30v0S/nTDRg66+BvJDCbafj10aOcEioiIdp30ku
	 qHKHXP1kivz6elkq9e8CrbHMcUqSLMpr0Hv4zHKSc4eKiZ7h+PAxzgf0DgDy2IX+EaQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ch5cxb9N;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798035110;
	bh=uqyXfDBU+JPPHSwHHrJuytrNkOBtC/P+QJ6pIG0u2f4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EMOtTxtN86vbtL7QEt/fQVh8Lf9n+GyozuAwevQqCROtg5KkQuY1IPCr0msq0TGbo
	 YojDiUn2HcznUhgSuNOX5c74PAwKvCYAETI9/xQtsmYvCN6oixq4N6MCz3pVC2a+Tt
	 qaLVnd5nhuuYD+E0OWc3Gjx6WmGHVUe7liHsKlKB4tlFeeF7zFGs+GVQPd5uWaQgnt
	 N2Q0p3AkbWFGSl2IBNFn7VHGROzDoHx5bxrBO4vw/YVNBueFpihZANlmQkwJMjCxbE
	 GWCE2X7c2POi+7qcVQwErOzZ3oS60cG0ziEi2Srp8tm2CqNjqcyxmn5tRxgcIg1NYt
	 /nTV4g7E0p7xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D046D40B10;
	Wed, 23 Dec 2026 14:11:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8BA82D3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:11:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 718CB40B10
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:11:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id afL0w-53BS_5 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 14:11:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4111D40B0A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=Ch5cxb9N
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4111D40B0A
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:11:47 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so6061585e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 06:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798035106; x=1798639906;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uqyXfDBU+JPPHSwHHrJuytrNkOBtC/P+QJ6pIG0u2f4=;
 b=Ch5cxb9NeHR2qRARISb3XXg269k71pbkznyBWhJwdFjXqjTi0NNldC5ybwBsm2Jy3j
 74h9a6Y6AFo/OWa8G2QrMaBIDYuErUgZKAKcUm3YHGKLqcPq2U6uD5oZNdTOhLjc4FT7
 JiGrrSjgu3XJX+oyfFUNwYXKO4V9TyOvfAOolWZYqNoWRm8dclCdfLEwIxr2fCSUoyey
 FbY+kwq5obXc83OOlnlaK2Nase9QdozUdWvB5FFcsCN2gBhlyXKIgLVfDdnrfWfFA9Bk
 VjsMdjSHvSkngJ1DLQSoyNUCHtx3ekGVGCsu2UXoYsd4R/oS7q9e2N+9oZePWKkAlDXq
 Hegw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798035106; x=1798639906;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uqyXfDBU+JPPHSwHHrJuytrNkOBtC/P+QJ6pIG0u2f4=;
 b=cS18cAHBhnUPDT8oMPQMVzJ7eJz0tzJXtczR8LEm4O/AHB7vTpokKxhbKfSay/804y
 4Ac5E2JlgRX+3DPQ/I+HQDk0EfvWLVMKDXrYm7oxNVIYPfjLiSl3J8aMA0ifyxo2j3NZ
 ICfq56ETNOi8jBTeogNl9jzCdP1LFHZ4XQJjqoPOnKRrbtDpz4iyIZF8CqOSKsYRmUMO
 96Ho7nza1B4VGChbI6QioiK87rUTWMxVwiPJcMa8KlRgXCxBnj2pJ6HKetzdUYkmw7PP
 lWbq1VlSirdMvIvFfwqpXJbkYAucIH0C0wR2D2bty0nx84bpKGRiKrvJ5rj/jAZerzZv
 5BeA==
X-Forwarded-Encrypted: i=1;
 AL+hErGzp5rJwXiNxfjeU5OY8qE+C+vH0/p9W3XKPQVTUgZxu5pZ5eOcAWtwVjj++San4bKrHoBczUo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEq5O5bKs1JyQ5Fq+Bx6H70sg/qnHPUnn3UVZm7/oAjhKeV0j7O
 E00WLzgsl5hHs2+w1fzDzwhn8Xy5DfGRSuzdjL/bf8nXj+jEGJ7+lHODUKY970zHC8Q=
X-Gm-Gg: AZFdTZewjJj2+wYVdw9r9v5abWmDT3EmV4K8ZxFuWCAsu6ghadT26YioA35dLboZqvx
 q1rbCT/F9GHUGu1ZYRvNfie6nzbqBxUL2db+KlUXeKsF2KGS1E6Rnp3XP9Xqk5eToJfykzZ7RWx
 WUS82J0fVXWR/wLUGAkPQSEI57MAMeC/mLfcE2I99KeZeL2SyONGEvDj+mvezfLr7cFnOSSIgxU
 MaJOuRuAQ8PxAolbLxCotEq56Mq6m6HqySZ+IggMApuYFvwAW4CNLIMmbmh+U1ZiICwcaGEOjbe
 LuaAntYWqJZ7JnNTN7pjLuwdtPE2MEeaax+b/UD82GRhK9D25+HdF4imIIif7Uj/ui5knfjEd88
 YYuVRW/sadulUVCUqX12kP1KvW3sjNsO/SAvyGiGv6R6hMhVyCXAtTHg5/n4BSuZkOl32NKX8Ti
 Y0lZS2OpvJOyMGL1hzC2U38QeJM5rE0YSU1xLfcGR7JKEsKs6eLg95HfKr8GZCPJFl6zQbZhU51
 piaFMZA3TJ1TrMZC/zYalgcK/q5fq/kXLVP3YoAYRAee0fD+GnP9mlo90NuLQ3rymIc9sWnhKSz
 mXA8QGQcmStK5X3vNygLZ0jRl6sckQv/kgfiBftYRLUb1pz8ALW30bPOi9O64Q0W1rXh3FRFXWg
 0q9YKNIrVmxw4gOcolwxP8Qco4Cebu5os+J7NK6WfH2o/n67g74BNMv+4gHh/wj8//3bmBo7r6y
 pvDjchD9/IPbc=
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id
 5b1f17b1804b1-4bdcf8b5e12mr95273345e9.17.1798035105961; 
 Wed, 23 Dec 2026 06:11:45 -0800 (PST)
Received: from ?IPV6:2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb?
 (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3635415sm199515355e9.0.2026.12.23.06.11.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 06:11:45 -0800 (PST)
Message-ID: <785200bf-b598-4e86-b2ff-cc3997843f91@baylibre.com>
Date: Wed, 23 Dec 2026 15:11:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/8] env: flash: Factor out the sector erase and write
To: Marek Vasut <marek.vasut@mailbox.org>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-4-65d35a7f7e67@baylibre.com>
 <540a327f-e7ae-4d48-8605-d7200c163107@mailbox.org>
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
In-Reply-To: <540a327f-e7ae-4d48-8605-d7200c163107@mailbox.org>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On 12/22/26 8:54 PM, Marek Vasut wrote:
> On 12/18/26 10:47 AM, Clément Le Goffic wrote:
>> Adding an erase operation to the flash environment driver would
>> duplicate the sector erase and write code of both env_flash_save()
>> variants.
>>
>> Factor it out into env_flash_rewrite_sect().
>> This also fixes both variants, which returned success when the sector
>> erase failed.
>>
>> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
> 
> This really has to be split up into smaller chunks, else it is unreviewable.
> 
> [...]
> 
>> +static int env_flash_erase_write(ulong addr, ulong end, env_t *env_new,
>> +                 uchar *obsolete_flag, char *tail_data)
> 
> [...]
> 
>> +        debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
>> +              addr + CONFIG_ENV_SIZE, tail);
> 
> [...]
> 
>> -        debug("Restoring the rest of data to 0x%lX len 0x%lX\n",
>> -            (long)flash_addr_new + CONFIG_ENV_SIZE, up_data);
> 
> [...]
> 
>> -        debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
>> -            (ulong)flash_addr + CONFIG_ENV_SIZE, up_data);
> 
> [...]
> 
> There are various subtle differences which are real hard to spot unless the code is incrementally changed.> 
> This is what I have in mind, compile-tested only:
> 
> https://lore.kernel.org/u-boot/20261222195238.99502-1-marek.vasut+renesas@mailbox.org/

Ok I get what you have in mind thanks for sharing.
I'll split it in v5.

Best regards,
Clément
