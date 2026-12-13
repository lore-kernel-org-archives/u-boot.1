Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77040606A327
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 17:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VyaaCc6G;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=MmVs0I3q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 495914064A;
	Sun, 13 Dec 2026 17:16:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VeFm-slDSg3j; Sun, 13 Dec 2026 17:16:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8269440668
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797182186;
	b=kiVRJaTfeSF/806kRtRDujICapqbmBxYR7DYVlI854z99Z6pCVmu3vvl9kt3AM+M7kk9
	 OMfZeVvBgzsKQr4mMKuzvuyh1Z6bYQp9fRObA5AZCbOy2Z5cVmyynm5YA8N0vLBOXDbyj
	 tlMkEpWHcwYqUYKw5nvUO/yT6ezt+QTeB9TNFLsZbBMyw3WP+5kNVRo5AvfYj+zVV/8O2
	 1UQt7KyacmpuN4N5W3G8HYSnK1gPI0Ju9vLjNhEwvX6n2BHjxtF0m8vRWW9cwfT3OO8Q3
	 JWbKRyoEGJ8w7Y5u2FAdj4QdCwIRP/pbLeUzxKwphU0FUf4q3lD8Cn6/YNk8c5vTjlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797182186;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=scQSmmL1WdRwi7ZTSciyExMWkkNWPoY8qSeCCmQL+Nw=;
	b=Yo5lkeHWtyS06BC9KWMqhbdPDn0j4MF7bwg09L+2Cb+cNQnE58b+Z0Vc5o9fUuReqWIl
	 wQIBRuJC4exJ8Eql85Hpg1eTXAYOAkvmkdGga1McH/hJ/nR6uMOPP9CmvOYeK9bH9gZIK
	 5B4uEsM3llMedFRAHSes56iav1bVwH20bYlQ8hhW04Bmo+5NUJyAwNBuP8Toi0IT8PH7D
	 bu4M2/yA17TXdsFV9nK/n/5Ha1zPiei5Zv3PyJ9JCy5zhEhUcuntulEdwjxykGFfkMlwj
	 yR1hKke0IJ8NAonUTxvxcpoZG+1YFwao7ThAtaXYSb5PFBj8798yUVo/aDQd0J6socg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=MmVs0I3q;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797182186;
	bh=scQSmmL1WdRwi7ZTSciyExMWkkNWPoY8qSeCCmQL+Nw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VyaaCc6Gqpeuw3WfCGDcf+T8tCFw72EBX2jCgpivilbuuUf9oySTUwFkdH8g5IQw2
	 6Gf8QVtIjrTffgWSrwOeVVKLZJMkQIUrWVzi00C/2IYs9T3GPgIymWdcnmv1S642mj
	 ju2MsbbXcWfQXgjMJyG8yFlmJv09TeI4BCppPUBzOVNb8lXyLS7/iDHJrhgQgaun95
	 aHYra4yf9+unUWqDB4IzmLiE/bHH7N6D2hGKxsRNShf3+4d2GWJ/pKGTGJcKi9opoV
	 th+M9m5oJVZcGdWcMXxP/VDgI2hWRGUGJjLy6cew5MTgYt55XLBDBGRmlfGV+bWP34
	 GsBnbR3rARwXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8269440668;
	Sun, 13 Dec 2026 17:16:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 67CE0372
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 17:16:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 598B740668
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 17:16:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xt1EABe1rD2O for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 17:16:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 83FA04064A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=MmVs0I3q
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 83FA04064A
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 17:16:22 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-71aea92f666so1615286eaf.2
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 09:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797182182; x=1797786982;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=scQSmmL1WdRwi7ZTSciyExMWkkNWPoY8qSeCCmQL+Nw=;
 b=MmVs0I3q+cGgrLBlj3ER1DgT+rWyYUOE9ypNq3CBpgxw0D3ZTGwBD6zyx/vAtSWP1b
 15gW8BO6eRXfYdfa4PgStXuVLYel8fZUE4zELZMo5o9Ylvz6hON9qwqTAAs/4/JGWXGv
 7RF4xwbEO9olULcYzvBdMRUx7baETgPp/66nM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797182182; x=1797786982;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=scQSmmL1WdRwi7ZTSciyExMWkkNWPoY8qSeCCmQL+Nw=;
 b=cZKLkD7esdxy7Z9lw2GkUl0fbcMNmxnOqPX3eEDVVTdw1kzSsJdTGe/pCRYFcfO9km
 8R1ULXgXMdwGMQCwrgQ4iGPhMnQXJfEN5MPBgDKEanb1vDVJW3lURcUuZ/bG+VsuzJNp
 d7WXfGRdhA+wBMnUNbOuKlYwtUv5yVHR6ZfLjBRwc7dIgh0fC3Kg0+4R/AGFtohSZ9tm
 +4YAymHY6NlYTBVa5oxAiDJlqvcY0D0j3hIUlOoF00RjLEBwqt83JIlRlynHvJPz8XKH
 nT6ABAcDth3ChNh4xJ7w36P+iotnUNdPFd7YUAV52Hfm+8ykxKRTOHKmOGfIh42yzLQ9
 C97Q==
X-Gm-Message-State: APuU4Z+Loy8XvuvQAaUuiL0G/FE0sApaJ02KpvdergojTRBdBfE61/hb
 zGUiVftxZ+fH436xG1WAzIiwd6MCMFPYizy4gX2RiYgsNyH5pgLf6Kqo7YM+3cSF0zY=
X-Gm-Gg: AZFdTZcs2XOp120+9I+XB4fhgscmciUbSBT8KZcNsKbXXtACNBEPVWZBzCkqZ2MCYpZ
 qlAGcn1HmdLi4XmiAtsV+nymX8413nXyFCqgUMfneDyqvSH14TEEl6hucN5cGtQXovY9ee6o36D
 UjqGl5J0Q6wjdP1kvP+yD28yaoL2O/lzPUMvpA2rMO0k+4LhvvJZgTvvdPQIDdwoA7FXh/2HljB
 Q1e/9X7gPV1UjCRfbCIlzDeRUNpmAE2w+meLN0O2BlhWqvedu65oAbJC6PypRWWfaOt/sVQI9Yr
 4X3zi6m7KPj9shiCgUdSCZ4DZJp5HAOf+fm9Fjlhv+e/5G/BAiPC7lLcj1MKUirwKlHjbCSNDIe
 pq5gG3USCNOKV8MHNW/ITQmW/3WpNIfR4a22WMtnrhdQns9Gy2s+R42wLc7fiZ1b2kWN4OXQJyU
 WX3Vks/kjgmDy2jdi7Gj0O6JvxD8ZMhFaHaaFDxJ0BmDaylOnng7ozOjz2hQN90pZ5djXyWKZeL
 jNDNLw4Qt9zz8D1Y6QG8IxHqQuNirD9df/bJJjO/h44w8yvYB9qU/I2aY2u97Mz/JEsSyEtJzNV
 rt8xeUTXhVs5NjzPn9pIyafV/M4m6FG8xxq0x7HHg0uhSRNCJuK0IC3LD1qm9jE2IS9EWqQt4xV
 ejiisFJqnr2CkiyDAIqXz+wvTI5Nlw8VDGXBFaogKbkyI9Imfb5cPumoyfcVoTHZcjIiljZDx7o
 t0Uqb9VUFwaV1rzerLM7BaV4yCFh+FTVQDP4fOeK5NFDPwE/dbqcZFvg==
X-Received: by 2002:a05:6820:813:b0:71b:78f0:73b2 with SMTP id
 006d021491bc7-71c623b5f15mr4125091eaf.32.1797182182061; 
 Sun, 13 Dec 2026 09:16:22 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4ff5acca6a5sm3366450fac.8.2026.12.13.09.16.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 09:16:21 -0800 (PST)
Date: Sun, 13 Dec 2026 11:16:18 -0600
From: Tom Rini <trini@konsulko.com>
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: u-boot@lists.u-boot-project.org,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [PATCH] arm64: renesas: Reduce size on Renesas R-Car Gen3
 Salvator-X(S) again
Message-ID: <20261213171618.GF3263933@bill-the-cat>
References: <20261124142648.947401-1-trini@konsulko.com>
 <3dc6575e-792a-4e51-83fa-fcb64ff880c5@mailbox.org>
 <20261124182201.GU3176972@bill-the-cat>
 <20261208200442.GT3176972@bill-the-cat>
 <f9fe0cf2-03de-466e-9d06-5a57fcd6f45e@mailbox.org>
 <20261210135753.GZ3176972@bill-the-cat>
 <20261210140645.GA3176972@bill-the-cat>
 <6d37fccb-8ec3-423b-8b65-aaa59ab75537@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="S8kVRH8G8BDAe6T8"
Content-Disposition: inline
In-Reply-To: <6d37fccb-8ec3-423b-8b65-aaa59ab75537@mailbox.org>
X-Clacks-Overhead: GNU Terry Pratchett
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


--S8kVRH8G8BDAe6T8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 02:53:06PM +0100, Marek Vasut wrote:
> On 12/10/26 3:06 PM, Tom Rini wrote:
> > On Thu, Dec 10, 2026 at 07:57:53AM -0600, Tom Rini wrote:
> > > On Thu, Dec 10, 2026 at 09:15:44AM +0100, Marek Vasut wrote:
> > > > On 12/8/26 9:04 PM, Tom Rini wrote:
> > > > > On Tue, Nov 24, 2026 at 12:22:01PM -0600, Tom Rini wrote:
> > > > > > On Tue, Nov 24, 2026 at 03:51:32PM +0100, Marek Vasut wrote:
> > > > > > > On 11/24/26 3:26 PM, Tom Rini wrote:
> > > > > > > > To save even more space, as it is an issue again, disable t=
he expanded
> > > > > > > > help text for commands.
> > > > > > > >=20
> > > > > > > > Signed-off-by: Tom Rini <trini@konsulko.com>
> > > > > > > > ---
> > > > > > > >     configs/rcar3_salvator-x_defconfig | 1 +
> > > > > > > >     1 file changed, 1 insertion(+)
> > > > > > > >=20
> > > > > > > > diff --git a/configs/rcar3_salvator-x_defconfig b/configs/r=
car3_salvator-x_defconfig
> > > > > > > > index 50bfa1853241..3a51886fcf2b 100644
> > > > > > > > --- a/configs/rcar3_salvator-x_defconfig
> > > > > > > > +++ b/configs/rcar3_salvator-x_defconfig
> > > > > > > > @@ -31,6 +31,7 @@ CONFIG_BOOTCOMMAND=3D"setexpr dloadaddr $=
{loadaddr} + 0x200000 && setexpr dloadadd
> > > > > > > >     CONFIG_DEFAULT_FDT_FILE=3D"r8a77951-salvator-x.dtb"
> > > > > > > >     # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
> > > > > > > >     CONFIG_SYS_EEPROM_PAGE_WRITE_DELAY_MS=3D10
> > > > > > > > +# CONFIG_SYS_LONGHELP is not set
> > > > > > > >     CONFIG_CMD_DFU=3Dy
> > > > > > > >     CONFIG_CMD_MMC=3Dy
> > > > > > > >     CONFIG_CMD_PCI=3Dy
> > > > > > >=20
> > > > > > > Where did this show up ?
> > > > > >=20
> > > > > > When merging the rc3 tag in to the next branch.
> > > > > >=20
> > > > > > > I don't want to disable longhelp, that is a really bad user-f=
acing change.
> > > > > >=20
> > > > > > I disagree. I'm not sure there's a case where users are relying=
 on
> > > > > > longhelp and don't have access to the internet to verify syntax=
 of
> > > > > > something. Your DFU patch also resolves the issue, so I'm happy=
 to
> > > > > > reject my patch.
> > > > >=20
> > > > > So, with trying to merge -rc4 to next, we hit this problem again.=
 Maybe
> > > > > lwIP needs to be turned off on this platform?
> > > > Why is the S-XS growing so much in such a late rc ?
> > >=20
> > > It's an interesting question. It's not growing in main, it's growing
> > > when re-synced back to next.
> >=20
> > What did change, a bit later than I would have liked, but was still a
> > while ago now, is we brought in updating our lwIP tag, with -rc3. Which
> > grew everyone using lwIP due to upstream fixes and so forth.
> I assume the S-XS issue is now mitigated by the disabling the SPI NOR, so=
 no
> need to inhibit the longhelp ?

Yes, but I still think longhelp isn't terribly useful these days.

--=20
Tom

--S8kVRH8G8BDAe6T8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHQEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCax7S3wAKCRAr4qD1Cr/k
CmiTAP4wRL42n2S9dPI0NW1tVDJKXR6hgBKEe7uvB1JzWFCjGAD3UuXXZhiS5uLM
/B04tQScR9iQ0Kr3ViHlgNaf09JnBg==
=1FPT
-----END PGP SIGNATURE-----

--S8kVRH8G8BDAe6T8--
