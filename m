Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF988606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rDwcTGa8;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eetCnWor
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27D9781F96;
	Thu, 10 Dec 2026 09:56:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sK_Qs99n-vXI; Thu, 10 Dec 2026 09:56:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1009B81F92
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796896615;
	b=Oe2hw+wv4c5f2FTfM9+oZr7HmxzwP/PTqkacGWSD42vp9A8/sETe6kBWHioE+ys/XMGQ
	 srGngWt54f3YAUAtxrFwfG6+HXRf/4pjVjQ/1NWAiShYl4sIrDMQ7C7mObonueY47aSV8
	 rMZ+YQEl9mwSrvFvytuOt5hhS8SfTpCR58V6viszBzSJ2bf88GoLKScyN7aqwirUuR2zo
	 hEDhaOUoaLPSAsEPviHkkoqKJU8CHlAE9Lffhgf8eLA0eXUhP8IQuS9fC+1YZaZHVRhsK
	 FNaiPgBWnKUYXjm1/ZXtOEnAG60FznaEQuN+Oev0zRuMT2nzjeVnrmrz1Sj8MMhemxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796896615;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=q4nhK0gdJAb14fYb+9+e0fr+q1hzWB11LWcsJMqZ+Ik=;
	b=jo2KF8n+Q7aBTjj3H5j+OcaZUkk4393RbWAZ1Wh87g5c+4E2L+5CvalnDaJVDPD/TRTZ
	 kS47eccniec3FydypNYlZA7qMjXh2wDG0+a+vIWP0S+xQqdFtMkwhztkVK5KvL3vMpQC4
	 wq9JCUXPfUp1G7QDqI23WqjnuVXoA0KXBF1Y5Rx3y/ayPIZKT27IDTBuuu30Cazg5UxFT
	 qj9z7HAQSJK7v3SeHgzuHIS/iNUW+Nn87AVvjvC67zItFs/WzAxpgp5zQ8rHMJovzZNwe
	 m3i0wrJdK2L3vbVveR78R4yETc6rfvjyvO/5Tro+NwOBRhim5SKmRhfvJZKW6dhn53g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796896615;
	bh=q4nhK0gdJAb14fYb+9+e0fr+q1hzWB11LWcsJMqZ+Ik=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rDwcTGa8014/X4DcVGRJdqto84jKkABfdJPN1VTswfPTYIO0PoWtO+r7vN/vpPRYb
	 ae2FnC7w6OhjaHhnYWYS5S5lzUZZ/ciEIlXkkrHiWf+AV8bpE43OLrmDAk+NucZD+v
	 gzbqMqUzsrHX4OnpatR+ZV2jI4fdE5I3HAVysbhNgLLXAlhQo7ef/VqndJmxFJTXsG
	 5573wqCUOzNFXsAHsd8VLbKpCzIrWgxEi/IjKUEDi2l5921Jyd2gnim4PatK7c5sWH
	 Xt5NlOWn2LdmHbUNKPEIV204/Mnxc3DPARqkMw2kTpNCi17Lnx7KlJxkqZNnjd1cFM
	 X/zl+rNF4/1jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1009B81F92;
	Thu, 10 Dec 2026 09:56:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EF648372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:56:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E150260787
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:56:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bq2TQ8UG3yqb for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:56:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9513C605E7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=eetCnWor
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9513C605E7
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:56:51 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso16267405e9.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796896609; x=1797501409;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=q4nhK0gdJAb14fYb+9+e0fr+q1hzWB11LWcsJMqZ+Ik=;
 b=eetCnWorcNQlOskaqtq9ipJrYgbnsJ2Ij5FKUCPyGtPvHkBAYzFUloUflKmvqYtm9V
 kl0pT8RwnwWty5FJmA5JBMUMdpWry7Ho32Hy9tZBcbB+7D0wE/kzM9x1ENGlAbzQw1Lx
 moA708lLuX3GB2+VJwiljWZTlBSR9WfAANtD+T1fuRAQaKmv7G1qpikGCeA8Miughliy
 XXKHEYWM1mG5lt8Qcxdxc3OFRAWWVMH3VifyNr3qrFaN4I052g4q4/ef/kCDZyetZtmM
 FSYh4xytkPiZbhrEyrk4+G+DIYdUrIZrmG4ySKd5WEds5KuuWSNdpKFS3C9YBzSdwIcB
 ttHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796896609; x=1797501409;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q4nhK0gdJAb14fYb+9+e0fr+q1hzWB11LWcsJMqZ+Ik=;
 b=g/jakgQbCRCyckcdJ9IiUVQ+GWakfuZKlBLwB0Rv3fgOzpnUUhLyYsuzvSYBumvveP
 Ejh9XggUyW44TbtnxPeAH/EmaV9zMuLfCuoeLVP0mgW5I7AGdUTtYm+jW+Ose7dwuwg6
 /WuCFoyPTrpmbkhrxqRP61uA6EQNiwm9KLUIK9w4/E9OS8JX4Scjr9LxQnF+M+t+M+h5
 MY+ehGzkqtobI6Ew/v1KUq/r7Xhkfxmzot5FqHPRf3KKHkyuefK55k7Fc2PID+ftWX3O
 NiU1gQnxummQ5+X2rw2boVHHMD2GU/H9spfxoEFo+Y1PEqjzSD/W3h78SQ8HWturl2Vm
 eCjg==
X-Forwarded-Encrypted: i=1;
 AL+hErFKsVT9dIrqF2ApUDhp9qQbiTKo8BPjEvtSN/Us+xRcy4m99346URCjcEAbjsYNT2dqyPiMI64=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+8Q7yX/cWACQpob9++NN9M1PpN/aNFPCbXAOSN2G4DnkF+FsFj
 EThbmUcMtqplsx7MToeHv2oVh37WsXiSmE6RlP6aN75wxdWLHAMwE/7MBNr8VOxaXatewSEkVtB
 YSYT/57V33g==
X-Gm-Gg: AZFdTZeQLp2La8QrH7D4zAvV3NX3rVobsCs+x9wgPAMugHw352iY2hlqe6CXc5ltZ5q
 ecYnbYp3n6VqUiDIXQ0vR8eNqcVNdO07DaaIejhjGGUTxz2VcqNsXBu5CNhnLAG64FWcxN64g2L
 zFk0em2zs81S5TF+7ozv3vO4mbvnPfi84koCt/jtu5kalker77izQEx4We2NBe3RoEYlbLiS+Pv
 ekcGnZrY3aL8biKslljMc1T7fOEXe3YDU4EBbE1DZeJQwhwWYFCM8I1D++NKOWj7wnr81m4rgpW
 BrL03+WcDabRlquJ1fIouX4P3PD5RxF91iOom34AQyfi6ktfC9a5UvmiGdckapGnYmezFCka3so
 QPaEg2FCj11G5zhQzDNHBYzoC3cWNI+5l049PPx9Q6DKnX7IeMCFfNGAl1LXGEWYdR0SHgAPJdd
 q3GG5wSxHPll3uDI+pgDOrCQ91v38M8UMy95qFvE7aQBB4FPxWRzP6ThPeGFR3uDAkYfOypzrTt
 2xEIVFFHMPCSozIioxPO3wGhX04HBr12ylcwPDRERdtokik99Cn/QgLc9RIvXXcpC3ZrxFKuvbG
 zwWueEN4k9KU/p30TIKOPoox+frprflEhxyRNGX40pGAABtKGqFhgqGqUQ==
X-Received: by 2002:a05:600c:8b2f:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bc0ed14c6emr104086915e9.9.1796896597696; 
 Thu, 10 Dec 2026 01:56:37 -0800 (PST)
Received: from [192.168.1.62] (140.30.66.37.rev.sfr.net. [37.66.30.140])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e167be0598sm6117803f8f.3.2026.12.10.01.56.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 01:56:37 -0800 (PST)
Message-ID: <84a211c9-17be-406f-88a9-40c97401f011@baylibre.com>
Date: Thu, 10 Dec 2026 10:56:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] configs: rcar-gen5: Enable env erase on the Ironhide
 Cortex-A U-Boot
To: Marek Vasut <marek.vasut@mailbox.org>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261026-clegoffic-env-flash-erase-v1-0-18777abd1bde@baylibre.com>
 <20261026-clegoffic-env-flash-erase-v1-3-18777abd1bde@baylibre.com>
 <976abcd3-f947-4273-ac2a-97f7eb10f367@mailbox.org>
 <0e93d02f-c708-434f-8f9f-4cac16e393e5@baylibre.com>
 <31cb1345-a095-4afe-a2a8-3351be47459d@mailbox.org>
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
In-Reply-To: <31cb1345-a095-4afe-a2a8-3351be47459d@mailbox.org>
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

Hi Marek,

On 12/10/26 8:48 AM, Marek Vasut wrote:
> On 12/7/26 3:35 PM, Clément Le Goffic wrote:
> 
> Hello Clement,
> 
>> On 11/4/26 6:08 AM, Marek Vasut wrote:
>>> On 10/26/26 3:41 PM, Clément Le Goffic wrote:
>>>> Enable CONFIG_CMD_ERASEENV so that env erase drops the environment saved
>>>> in the eMMC boot partition.
>>>>
>>>> Assisted-by: Claude:claude-opus-5-5
>>>> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
>>>> ---
>>>>    configs/r8a78000_ironhide_defconfig | 1 +
>>>>    1 file changed, 1 insertion(+)
>>>>
>>>> diff --git a/configs/r8a78000_ironhide_defconfig b/configs/r8a78000_ironhide_defconfig
>>>> index 527d338a663a..bb11166092e1 100644
>>>> --- a/configs/r8a78000_ironhide_defconfig
>>>> +++ b/configs/r8a78000_ironhide_defconfig
>>>> @@ -16,6 +16,7 @@ CONFIG_CLK_COMPOSITE_CCF=y
>>>>    CONFIG_CLK_SCMI=y
>>>>    CONFIG_CMD_CLK=y
>>>>    CONFIG_CMD_ARMFFA=y
>>>> +CONFIG_CMD_ERASEENV=y
>>>>    CONFIG_CMD_MEMTEST=y
>>>>    CONFIG_CMD_SCMI=y
>>>>    CONFIG_CMD_UFS=y
>>> This should be enabled in configs/renesas_rcar.config once , not for every board separately, that only leads to inconsistency.
>>
>> I did that in v2 [1], but rcar3_salvator-x then fail to build in U-Boot CI with "u-boot.img exceeds file size limit" [2].
> 
> How much is the S-XS over limit with this ?

0x351 bytes: u-boot.img was 0x100351 bytes in the v2 CI run, with a limit of 0x100000 [2].
 > I suspect we might need to get RELR in first ?
> 
>> In v3, I will disable it in rcar3_salvator-x_defconfig only.
> Please don't, consistency is important.

I agree that consistency is important but v3 cannot depend on RELR: from what I read in [3], it needs a larger EFI rework, so it is on hold.
Also, does it mean that once fixed, the size of the R-Car Gen5 env will depend on the size of the Salvator-X(S) env?

[1] https://lore.kernel.org/u-boot/20261125-clegoffic-env-flash-erase-v2-9-8d31a33a54d2@baylibre.com/
[2] https://dev.azure.com/u-boot/a1096300-2999-4ec4-a21a-4c22075e3771/_build/results?buildId=13811&view=logs&jobId=5999bdd5-54a0-5a16-613f-e50223f219db
[3] https://lore.kernel.org/u-boot/CAC_iWjLCDxebn2mct=sXWrg8AwwCjYsYO0Y7NrB5bABZyHGKWg@mail.gmail.com/

Best regards,
Clément
