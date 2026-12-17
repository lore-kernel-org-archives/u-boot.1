Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB49C606A336
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 09:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BSTBfdah;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKncFyDj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 188C160EE6;
	Thu, 17 Dec 2026 09:33:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oFM-qLV7U26F; Thu, 17 Dec 2026 09:33:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 460F560B56
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797499984;
	b=AZcEhJuOx8BeJUbiEdrQcjBKSdjr8+vYzAryi7yywYnxqn0Db1b5oYXPGRLQA2tNZ+QG
	 ssfm6n+UCUl8DMMNsjRUlOgLu3OQa6eFBN+8CC0GHpu7eTwatgwEXGQ8d+SRq5d0yCY9T
	 CKgweFAcP9EtPGYvaMiP52MwGGf2LkpqVM5spAkVifP1/xuo23kGDQfnk3ZKwA/TteBeQ
	 s3VWTP6WYjj8+U1SZTqjKV+mJet3i7NL21zNkMc6tp4GrRqkTccY7AolY2s4R8FfnjksL
	 LDVflwUvo/aHyZkVSxuLh+UkBRlMK7bs08ASaKSER14kNDSHKOGHBCcgigKec4HB/8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797499984;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BNIuRVrm8d5FTmVucloesjVLiX9aFEw7ITLjux0Du64=;
	b=spCXEXaCaXnTMYjFmdUn4Bv2rVPih84pCzVHDUgyjepxO54PUi2HwKoKG3J8Ttopx0Ns
	 8FQvfk/1ypTvEPO1lPICVIXvXh7zHOwNJmn9RpUlG754f85Aq4yEuEgVARekwyK7XfIbs
	 3/gCsqogrqMtMz1BxXW3f2a7Hl6Eqg/+u8tRta7Hvk85EC8+zAydmPQBfP9Z/7Hyl3OVp
	 rdTo235Vaa54W2g5XY1gQSmmvSSGD6IrRq0uD94vWcIifdtZChN5TPes91+VmsZYK6NYN
	 S6UI5Iezr2Tyn6WSaheUtDX4jLqx2RhM3Vd2gErLVYGPk6aV7rRN1Dcomf+wQ7RTp3Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKncFyDj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797499984;
	bh=BNIuRVrm8d5FTmVucloesjVLiX9aFEw7ITLjux0Du64=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BSTBfdah4V3yN9vKh84It6V6lNFJ11aFDGeGNrNiIUASsxob2cr3VozdbFUfBA4jW
	 vYh00wCDHR7EuYKMGeMzocIA3QQA88Qq/9+RtzRp3mKFoZX9LXLLHpYy8EAAezb2Z6
	 3t98+aB7t2AlFuP42UgNIxqR7vQaBg09oWQP4E0SBlZ20EvamC+pjTGehEu/N7scxV
	 WQ5aOiYQfbLuchsaKg7ZSkrFBfgz22tSPiZP5/hz3eIweEsOBMH/7GMT380jFDCu/J
	 g5skKurHu51VTGHE2K30W1cCSQcJABXHelLzDHizsDxqu0wd0qiShMv6WkC+QzJEKu
	 8QKOp01zbuLLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 460F560B56;
	Thu, 17 Dec 2026 09:33:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 79D12105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:33:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 597F860B56
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:33:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oQKQ-1PrCwP8 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 09:33:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 82BF3605D1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=ehristev@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=kKncFyDj
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 82BF3605D1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:33:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 045AF605E0;
 Thu, 17 Dec 2026 09:33:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A35471F00936;
 Thu, 17 Dec 2026 09:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797499979;
 bh=BNIuRVrm8d5FTmVucloesjVLiX9aFEw7ITLjux0Du64=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=kKncFyDjRVGvfIXYOKpkxICFLXKDOsmHYiAMO+AaEByLUrZzSd1IROxavsrvWixMm
 gujRB/ksR2KSKk839olqX+BPLr7Ia68EtXGc8ciDqtIYnLvBbh7rl7oxOdmHtSR1dT
 tqeIaAss9FGACsB7QTceNW2RGRNmrKiifawWN6ZcRHOAJoUW5LgOoJGHPRC12VlDCp
 DjGgS2gHWaSFTnVZRFf7djzlqICjKl90CZlsQod2BgiZRcWoGVDP4wcyJQOy1HKSwY
 Knl+MA9vr5pZg2VFGRC/LIgm3YvV72E6KAsmNtEwo3yNSL/tUMHuTK37yps418Ey3B
 kABuS5vuzT1oQ==
Message-ID: <b8fd850f-337e-4eff-a2d8-ed60bfef139c@kernel.org>
Date: Thu, 17 Dec 2026 11:32:45 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/15] mmc: atmel-sdhci: include arch specific clk.h
 only for AT91
To: Robert Marko <robert.marko@sartura.hr>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 peng.fan@nxp.com, jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 jerome.forissier@arm.com, marek.vasut+usb@mailbox.org,
 u-boot@lists.u-boot-project.org, luka.perkov@sartura.hr
References: <20261211133730.975206-1-robert.marko@sartura.hr>
 <20261211133730.975206-8-robert.marko@sartura.hr>
 <2d1fac84-e07c-4656-8e3d-0a4542ceca3c@kernel.org>
 <CA+HBbNHH5tz3BNqc=oP6EkqHjzaTDM9+x3e1tV0OyBHL2f6yKw@mail.gmail.com>
 <CA+HBbNGxuU4_mvxJ1ipk9NqsOPyu_53x_v2XDC2SNNL_SU8onQ@mail.gmail.com>
From: Eugen Hristev <ehristev@kernel.org>
Content-Language: en-US
In-Reply-To: <CA+HBbNGxuU4_mvxJ1ipk9NqsOPyu_53x_v2XDC2SNNL_SU8onQ@mail.gmail.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 13:12, Robert Marko wrote:
> On Tue, Dec 15, 2026 at 11:43 AM Robert Marko <robert.marko@sartura.hr> wrote:
>>
>> On Mon, Dec 14, 2026 at 1:04 PM Eugen Hristev <ehristev@kernel.org> wrote:
>>>
>>> On 12/11/26 15:36, Robert Marko wrote:
>>>> Microchip LAN969x will not include any arch specific clk.h, so in order to
>>>> support it only include <asm/arch/clk.h> when AT91 is selected.
>>>>
>>>> Signed-off-by: Robert Marko <robert.marko@sartura.hr>
>>>> ---
>>>>
>>>> Changes in v2:
>>>> - Patch unchanged.
>>>>
>>>>  drivers/mmc/atmel_sdhci.c | 2 ++
>>>>  1 file changed, 2 insertions(+)
>>>>
>>>> diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
>>>> index f3a030ffde5..2b6d64d1425 100644
>>>> --- a/drivers/mmc/atmel_sdhci.c
>>>> +++ b/drivers/mmc/atmel_sdhci.c
>>>> @@ -8,7 +8,9 @@
>>>>  #include <dm.h>
>>>>  #include <malloc.h>
>>>>  #include <sdhci.h>
>>>> +#if IS_ENABLED(CONFIG_ARCH_AT91)
>>>
>>> This is weird.
>>> It is not recommended to include conditionally. The header should
>>> include conditional stuff inside , if AT91 or otherwise.
>>> if it's a dedicated at91 header it should maybe be under some a generic
>>> header, or it is a generic header , in which case it must not be
>>> included conditionally.
>>
>> It is an AT91-dedicated header that is currently shipped under the
>> mach-at91 itself.
>> If you look at it, it's not meant to be shipped as a generic header as
>> it exports parts of
>> mach clock symbols, or helpers that are used for non DM support for AT91.
>>
>> So, I am open for ideas that would allow compiling on non AT91 machs.
> 
> I guess we could ship an empty clk.h in mach-microchipsw but that
> seems like a bit of a waste.

That is one way yes.

Another way would be to get rid of the clk.h from this driver. clk.h
inside mach apparently is a hardware/platform specific implementation
that needs to be removed anyway. The SDHCI driver should not need any
platform specific, all mach specific should be derived from DT and
specific clocks should adhere to clk framework (and/or including CCF -
common clock framework).

I added Claudiu, maybe he has another opinion on this.

Eugen

> 
> Regards,
> Robert
> 
>>
>> Regards,
>> Robert
>>
>>>
>>>>  #include <asm/arch/clk.h>
>>>> +#endif
>>>>  #include <asm/global_data.h>
>>>>
>>>>  #define ATMEL_SDHC_MIN_FREQ  400000
>>>
>>
>>
>> --
>> Robert Marko
>> Staff Embedded Linux Engineer
>> Sartura d.d.
>> Lendavska ulica 16a
>> 10000 Zagreb, Croatia
>> Email: robert.marko@sartura.hr
>> Web: www.sartura.hr
> 
> 
> 

