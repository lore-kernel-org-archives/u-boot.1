Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E08606A31C
	for <u-boot@archiver.kernel.org>; Sat, 28 Nov 2026 22:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0FdmEkBp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKthLsaS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 93CC06063A;
	Sat, 28 Nov 2026 22:33:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vK066NT9CIXU; Sat, 28 Nov 2026 22:33:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BF36960619
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795905210;
	b=dQ4lNpkcvxntl6kzclD5SsMX+m7F5328MywbC/oDAJVQP4nc6GQ/e5MlWjuTrpUNYT3w
	 RCtDX4wBcGDZps6qFipnXVAHGazRJ/2YzLfKdfmBe02ZAscqQ0T/JdWNj2wzk1otP0453
	 zKJt1duUF7MpbBrBQ7snvNxh1D/k66owT2ftwH3/YI2rrYOcFPXFBJCrXWWIOLYKhQ7kd
	 LFf/7chfquboXjLNcU1KCzJoDdNQZ2NcLIUZcqfMiZfPH9rwSnguK99UTpVq2alB7UArV
	 76sn+zQ0a1EWflsot+2go190jb9aYsdMcXU7CHjbZLuTqnIq54ynjb3tKn+upKINthA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795905210;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=haDkVpTrHgrHHCutdtnvYQsDycqyCAbCVhzthDJeYLE=;
	b=Is5sZsvPlQjAbvFqI3B/5oNhMww83GTp1xlNXj63Ii6DsT9grDwjWDLfO7j638BRw819
	 1CtrMeCSBQWSGwQ1y1+oJ2t2rW8jp/zizySm/76LqLfY8EYrq3cSaw/jW0riG/eoSqyLR
	 0Bcjqcc/qQ0/mK/MgUFEzaDthBAlETDjO4fXW1wmgGAgPSRQ61LzRpSjwsLQtasLCJ/OU
	 R26XzSbw/T5gaaigR86EBlQUtO9+kM/2gg8ZjYOMfgdNluyeVocDBkgbfN8CS86gNVNEk
	 1nS+btZLBz0bzzNmURfG1bqqZI//5DS1JseJqqMqvSetQjja71RFbKtLX0tG4/bVwRw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795905209;
	bh=haDkVpTrHgrHHCutdtnvYQsDycqyCAbCVhzthDJeYLE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0FdmEkBp5DEbdIsKkVfUqXhe592CNRfn8OApBRQyLon2IsgOfY9xooxggOm5FWRw8
	 kBdG4iRorXnZWUZzskRr2qa7HFKPOzhhLOtIkNXtCO/Bk0++tlfkE9tjNxF1/4u06V
	 WLsgipFcIPEMG/W+SZDcXBclERUP1+/AqPKX+QBRnSlIGqGlmhlUaJOZHS+gVdKHHe
	 UBZUnc3hBjkJ8Hw7ZqKd39Jby73d8kLSxPKHc2KlLyVF28IHBF3rnNtqwtHaGiYyeg
	 GQRgGNnLKKyl2ywVHRXSmTpOCKmXCKmA0wOguvb/1dIhqN0VPTCY/ZVnWe0faehvNJ
	 Zik/ek7bLUwDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BF36960619;
	Sat, 28 Nov 2026 22:33:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A6E7549D
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:33:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8CC31405D7
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:33:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T0krkPEtb3uT for <u-boot@lists.u-boot-project.org>;
 Sat, 28 Nov 2026 22:33:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D6CE6405D6
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=linusw@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=RKthLsaS
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D6CE6405D6
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:33:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5AC2B40669
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:33:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5641F00893
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795905206;
 bh=haDkVpTrHgrHHCutdtnvYQsDycqyCAbCVhzthDJeYLE=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=RKthLsaSWC3Fvax4gMRxGEk2ulBEElM3WmFW0E+okjXTBNPQXu2LnJkUZPFveTN0Q
 bLzFi6i81yV0LDbsNO79TJSnWFEp/FqHoR/e3WRAI22bpLuql3CqG0TgTezaAjAWNu
 dccm9P6P5uMqhKVNn7yWyBn1scoGUB3HO+yqUj0FLAcAxwfFvC1hjb/nJ3Wf22/smq
 neFQQ71ky6rhUZcMJKg1Gyb+XAdK0lnNBpLD+5RUBNCsfSG2Gx1a24m94ZdDyFYjtB
 o4gteGC//FiAtzCW8m5kyYrIsZ2c97/5MZQ+uuzc5BSSTTRd5rdPzfimwVZnpx1Ze6
 rFg8UGQqtbdRg==
Received: by mail-lf1-f41.google.com with SMTP id
 2adb3069b0e04-5c14f3dab09so4493171e87.0
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 14:33:26 -0800 (PST)
X-Gm-Message-State: APuU4Z81Oyz63G5VSu9Et7mVl9iV4s+vsPXHNnmeyD481YjbetVBrYq7
 iUWNAvUVaiJo/ZM34QlG+kJLc1QnlHBfs3rz7RivRIxAidj1nE9QoLFRS3d2UsoLUoheFHu2pdX
 +lP695/vWCmv3hdOuLNljPYUkmFDLk0U=
X-Received: by 2002:a05:6512:2301:b0:5c1:4b52:4ff4 with SMTP id
 2adb3069b0e04-5c1bc8066famr7794083e87.45.1795905205052; Sat, 28 Nov 2026
 14:33:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-ux500-ext4-write-v1-1-0ca250dbe845@kernel.org>
 <awnD4nTwKFBigGnn@linaro.org>
In-Reply-To: <awnD4nTwKFBigGnn@linaro.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 28 Nov 2026 23:33:13 +0100
X-Gmail-Original-Message-ID: <CAD++jLnV2POTu9hiSNzVNf8YwMJE=HjdLLrkCP-SC91eTSgebg@mail.gmail.com>
X-Gm-Features: Aa3M54oX0IL6dmBGv9eIurrAXNgIJcs7dihX0Am1NtnzqR5gyx3ct48tGyEFwMs
Message-ID: <CAD++jLnV2POTu9hiSNzVNf8YwMJE=HjdLLrkCP-SC91eTSgebg@mail.gmail.com>
Subject: Re: [PATCH] configs: stemmy: Enable ext filesystem writes
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Stefan Hansson <newbyte@postmarketos.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 6:54=E2=80=AFPM Stephan Gerhold
<stephan.gerhold@linaro.org> wrote:

> I don't think a EXT2 partition is compliant with the EFI specification,
> so we should probably change the Nura device ports to create FAT boot
> partitions, there is an option for this in the deviceinfo file:
> deviceinfo_boot_filesystem=3D"fat32"

I just assumed Nura's build system knows what it
is doing :D

Yeah... I should send a v2 enabling FAT instead.

We only need to read ext2 I think.

> I don't think this change hurts though so fwiw:
>
> Acked-by: Stephan Gerhold <stephan.gerhold@linaro.org>

Can I keep this for adding FAT instead?

Yours,
Linus Walleij
