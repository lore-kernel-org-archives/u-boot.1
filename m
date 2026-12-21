Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20ED7606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 22:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Mbam7TXJ;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Xj2Dzz8R
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9CE6C6063E;
	Mon, 21 Dec 2026 22:49:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4Tta3RTooGV2; Mon, 21 Dec 2026 22:49:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9382F605EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797893388;
	b=JRhqll5GI6QGcH3q+wYLpY+x+/pwonoI24ctffBvWDy32W5xfLbUnHWpT14N7s4eHVm2
	 lE/T1uSSw8YDjc43SdHoBJnzZpnBFslJrXxeawtoGiusg0XjzR49JoO9Ed0c6QzoEqynI
	 yVaiy9kMO16Sjqn50DB3ZaJ/f5ByW7zhBApX3f//8xRLhlsjQoeslHS+AJGK8uDOrxZY+
	 6XNpyYNRAY5QNJn6PdBoo0Udxe14sMePJG9Ue+jwE+3wwSK4n2oGmBkn5ANwP1B4Aja4I
	 OwQfUzx0CBF+oAkfrQ8yeEsMizC9jiN4FaMIrY0K8WSvlAhtLxIcZZ0hqzrbvATNfkQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797893388;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2oiZq5TxaaaIQ2uVYdQO4jCz49NtYhhGeRAwFi13hPw=;
	b=iacBTGOHdz4C3GkfT3LYZgAuvF+rREUFAUb79TnNYPC1slMwqW6cylJ69MlYvL0UDpcE
	 GHW4GTGCX8rx3HjpuNeih2FLfHP5nG2WQfP7zguwTyrlLk+9SCDd8a9DXhQBSLANAHJGn
	 y/TJsC/7iZ9ptUYyEub+sCas893DqnnnWBfAhydeQAA6z7H1vMcXauiPWXkTaLJp+yVbO
	 CGdaEcWhfpjYzpXU+w7f+dX0qrn3D1YgWY8pMHr/BTHz6AA9/zMYb2GnJPrwBpBZ38Dyj
	 g/K076bXcZdIvKTYwlbSvmHvc/9Pb4o2v5AWkYt/eUiAQ6rbOCD3EY1vH/uX1G7nHBA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797893388;
	bh=2oiZq5TxaaaIQ2uVYdQO4jCz49NtYhhGeRAwFi13hPw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Mbam7TXJRsXjki1U5Vd3DBnGi2Oqrjr68zfm1vT9NQLnEu/gOid8/EE0IsRB24gIS
	 Xr7+oCb8aIgaNw0qJiifMYIkjm4zS7J0sJfDhmU39NHWqzTAwJ6MjviwFbVn5tKrWV
	 VjkmDfurERLP+IJrXNOEh2T5VeV9RLQPFzCW5PFJxBKUmwhJPIpBc+Jjra2rp7RVix
	 ab+OKW7EvkrnnpbjT1CLc/IUD+ZKN2smvq/B5tgq1Z0DX2tRgnZxRuY5ZKjwjWkLxh
	 GMmmtMOWScnF3nZNzpsEHL5Tpkx9u6Aby4nYXQtVmOpp0gYmCJ+5mlJjQ51QCta3oJ
	 +aAxMCDdM9vpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9382F605EC;
	Mon, 21 Dec 2026 22:49:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B4F62F5
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 22:49:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1437C40508
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 22:49:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3xDCuPZW5_XH for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 22:49:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 20A7B40503
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1235; helo=mail-dl1-x1235.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=Xj2Dzz8R
Received: from mail-dl1-x1235.google.com (mail-dl1-x1235.google.com
 [IPv6:2607:f8b0:4864:20::1235])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 20A7B40503
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 22:49:45 +0000 (UTC)
Received: by mail-dl1-x1235.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so292330c88.1
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797893385; x=1798498185;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2oiZq5TxaaaIQ2uVYdQO4jCz49NtYhhGeRAwFi13hPw=;
 b=Xj2Dzz8RoJgnPhxS8kibj/oW9GD9h/wcJfgwd96g6euIDFWC6SB2M98EhvAnBb1SiG
 qzW2Q6uvevIWhTcUsPF4N6zf2ubC88V9qgCmzq5jfq9kHWyBVRjcwrXoXTV8dZwbjoRu
 h9+tJYHeQPbTg13/zkrsdQ/Tdz9RXMy8mL5VrhxB3s568T8vTJ5YGwNiGfqS1hH7RJ/1
 CvcXGyZjDgBoxsugOWqEcUme2K3aRTHd+BtcfnYjZTXhuaYXWJrMCanaQo2Ua93ld7Il
 wN36Ci+nFCUwFwc8iMi08X2ZoHoOm4S3MdfmOqHB77FLUIHnZB2gSfe7Dx0FpZ5VgEyW
 Wo2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797893385; x=1798498185;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2oiZq5TxaaaIQ2uVYdQO4jCz49NtYhhGeRAwFi13hPw=;
 b=ei87eAPFsWQvRkVhNDRK9ZfWz1CX55Js5qx0FsR3TFfFN2l6Oz7Patrlal44B0g8WW
 EmWIuF9gZzadXza7dNkBxE+DGOIewzDCOdZ0p6p0XS/k3nNoauHJsUhBAKpwR0cwsvMI
 oM0GGbJuLbiTR0w86bsCXUe3bNRJw4a8HYaaxVHmDD7vNyCzUBQnQ0GGgu9n9NX7bpwC
 mho8f2RYPZb+qt1q7sCKjJO0cUgFTxkBiC6JWFxVEyOrtHj2yS8nlgSlLYWLuk+JeuWX
 ye21YQBNYNwTksevlbknSkA1+97inaLzkIMzLMhkuwOwpb8oAYNgOF1hfYQ+ZqanBXkN
 oumA==
X-Forwarded-Encrypted: i=1;
 AL+hErEvjUboaCaZEQ/WwgtldH/UCH8rQWOIWUpJXv+BMKULYGLKpM80joEGnQs+jkebWzwbDcIkNPs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFAwKw8MoEpd2VMer7AbFW19byPK/ZjYlXVdepAhbe3p60QXtx3
 fsjyHSOmNXlkH1vU6SDfkZRnCxBtCXbuMdEsKogo7CGSNTBoo6ouex+5C646rEhywht5fimzo82
 gYVCxvPw=
X-Gm-Gg: AZFdTZcoljy8zrh52lLUTXaObaXp6WQ1qJ/tJD+6ZW3LPCBs2I8UZu2ooJPCrdeMMJY
 7wNi9ISFOsb/R0jRtMBKUIzPH+4F2WdHDw1cz9alZ9THR8x3GcZzeWOSl389v5eXpgQVJOtTFLG
 4cI2sJVRa4WxWyJ0kZ7OBLqa54dCzDrr+slJ3/jaaRa9KU9N8L1Bw69bDW47b+kHi85FaAJSpUp
 /u7rXVxXe+JhAOsqiQpLUq0ECVVyuPB1bRVwKPUoZDoo00xA4UHRmMKUSQRuv8DabolxlyWTky5
 429orH3tlOWyNpP4FSmRg057BRc8cXbuoPSzNc+mTzMrOvKtOw6DvjWG8j8djp9ABH/oj367iQO
 t+1+1bvKqF4zKRmoauZamuUj+1N/40Lyv/0SaOdjz7f5P4rt+Gj4PnfFjj0cy5UGYqAWcEeO9jS
 dcTd0uVVkqTaCQgTyM84EYqDbpixNB28b1voqC5TQ2U0ZeX2FjO17iVIgzjYIh/Y5URKzEHL2TW
 iNQ+1+C4tQD6joATJL60ToWYWvjZIP0J9BtOYBe+0c3PQB0jYpK/iJHRmWZZ+aAB2UKkp2CVOjp
 /f9FcAkdT32H4pCA1d3YoTD1txHb+HNSZWpC57rObKOCOhbeTq5Ux/DN7p1VWuQdPBErdx9X/sl
 ga0HHKMvEdfNVonUOoDW6Moix4gMHxe1ol0ecZSrCpkYvxfphkoHPVVAAxw7qGJC8+5g/vXAvBf
 kCoxnsPRAzhztt9bxcqRUJF46/Qw==
X-Received: by 2002:a05:7022:b150:20b0:1c4:b62b:d6df with SMTP id
 a92af1059eb24-1c9b893f53cmr55350c88.31.1797893384540; 
 Mon, 21 Dec 2026 14:49:44 -0800 (PST)
Received: from ?IPV6:2a00:79e1:2e00:d201:edc7:af68:274e:349f?
 ([2a00:79e1:2e00:d201:edc7:af68:274e:349f])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160189a4csm26659023c88.13.2026.12.21.14.49.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 14:49:44 -0800 (PST)
Message-ID: <e7a2a558-9dcd-4f51-948d-1fbc41c4dd9d@wkennington.com>
Date: Mon, 21 Dec 2026 14:49:42 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Plans to upstream remaining AST2600 fixes from
 AspeedTech-BMC/u-boot?
To: Tan Siewert <tan.siewert@9elements.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Kevin Chen <kevin_chen@aspeedtech.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
 Joe Wang <joe_wang@aspeedtech.com>, openbmc@lists.ozlabs.org,
 u-boot@lists.u-boot-project.org
References: <20261221080011.3505787-1-william@wkennington.com>
 <2a4cf99a-044f-4b2c-af35-d7747ce113a1@9elements.com>
Content-Language: en-US
From: William A Kennington III <william@wkennington.com>
In-Reply-To: <2a4cf99a-044f-4b2c-af35-d7747ce113a1@9elements.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 8:39 AM, Tan Siewert wrote:

> Hi William,
>
> I reply as one of the owners of openbmc/u-boot.
>
> On 12/21/26 9:00 AM, William A. Kennington III wrote:
>> Hi Chia-Wei, Ryan, Joel, and Andrew,
>>
>> We are looking at migrating our AST2600 BMC platforms off openbmc/u-boot
>> v2019.04 onto upstream U-Boot main. Comparing upstream U-Boot next
>> against AspeedTech-BMC/u-boot (aspeed-master-v2023.10), most AST2600
>> drivers are already upstream, but a few early init and SDRAM deltas are
>> still only in the SDK tree:
>>
>> 1. arch/arm/mach-aspeed/ast2600/lowlevel_init.S:
>>     - Fixing SCU_HWSTRAP1 offset (currently SCU_BASE + 0x510, which is
>>       HWSTRAP2, instead of SCU_BASE + 0x500; affects timer_init and the
>>       eMMC check before FMC50[1]).
>
> I saw that myself while working on the AST2600 code. I do have a fix 
> for it in my local branch but never pushed it. Given that there is a 
> fix from ASPEED I'd rather like to have them to push it to u-boot.

Should I just send an RFC version of the series anyway? I'd rather this 
just have more eyeballs looking at it now so we can get closer to 
upstreaming all of the needed patches to run on real hardware. 
Regardless I'll start sending patches from my end if there is anything 
they missed.

I'd like to do whatever I can to help them get the rest of these bits 
upstream.

>
>>     - Remaining A1/A3 init synced from v2019.04 in 9ba828fc5e, 
>> 0f45281acf,
>>       9d7a2b123c, 88aa595c9f, and f8af74d730 (SCU040[18] PCIeRC/E2M 
>> reset
>>       on AC power-on, A3 UART1 routing, debug path disable, vault key
>>       write protection, and USB port B device mode/PHY clock).
>
> Some of these like the A3 UART1 Routing erratum or disabling the debug 
> paths for A1 and A2 should, IMO, not be in ASM code. I'll look into it 
> and send appropriate fixes after the holidays.
Thanks, this would be helpful.
>
>>
>> 2. drivers/ram/aspeed/sdram_ast2600.c:
>>     - DDR4 arbitration/grant/priority register updates in ffdd5528a0
>>       (ddr_max_grant_params, arbitration_ctrl, req_limit_mask,
>>       req_high_pri_ctrl, and regs->config).
https://github.com/AspeedTech-BMC/u-boot/commit/ffdd5528a0
>>     - DT-based ECC configuration from e971d16ae7 and fc48a99735.
https://github.com/AspeedTech-BMC/u-boot/commit/fc48a99735
>
> For the future please also say from which tree you have the commit 
> hashes. This email involves three trees (one of which I don't check 
> regularly)...

My bad, I should have just linked the changes

>
> (also, lol that there's an "aspeed,ast2600-sdram-edac" node but 
> without a driver)
There is a driver in their tree 
https://github.com/AspeedTech-BMC/linux/blob/25e2ef661b21360687715f5523cfe826776cde84/drivers/edac/aspeed_edac.c#L378 

>
>>
>> Are there plans to upstream any of these to mainline U-Boot? If not,
>> would you be open to us helping upstream the fixes (either new patches
>> for the SCU_HWSTRAP1 bug or forwarding existing SDK commits with
>> original authorship and Signed-off-by preserved)?
>
> I don't know about ASPEED's plans, but from my side my team and I were 
> looking into reworking the AST2500 and 2600 code and upstream it.
> I can't say much about it yet because of time constraints.

Same, I'm urgently trying to get all of our platforms off various 
branches from 2019 / 2021 / 2023 and working on HEAD ports for all of 
them so we can get upstreaming in order for any unique needs we have.

>
> Cheers,
> Tan
>
> (ps: I've replaced u-boot at lists dot denx dot de with the new list 
> address)
