Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9750A606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YqDK+9RA;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UP0G/9Bg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C7F360AC9;
	Fri, 11 Dec 2026 13:20:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zb8bI1H6vWLi; Fri, 11 Dec 2026 13:20:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 69C8F60AB2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796995212;
	b=cednAHSEeL+9h3dZ4srXIXq6iH9yaR5KsUhYC83mEY9e2xE3Yb8yqqY8lg7Kft+bAAyM
	 buXSPhoOdh9GWqlYo3GQ6y6X3rj7vTUYQ/nWYgUDe4UVLFBRHDZ04XfUB2nozSFUkXAmp
	 Sbq2a4NwyM7Z98WGTqt0IeKkawbQ7U0fIY/KmBExFmDoMicVpA0+njHH+qqH919MyxcWu
	 njJRVncAl3b3zOJOiKCWNBKCljiJSPFBn3nJaZeXSPVjOqtxCB9om96ftUhUJNO+KfSzo
	 ZhUebwpX7W6Pi5SzeAiIzs5q1IzNM0Qp/gjI2bv5HUP1ttmnAdAclHBJCT5YDj1uHhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796995212;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ks1U19L74F34lPNS5Odv8Oj8QIF1BD7u+JirfrwEolM=;
	b=IRdJy2BO5LGenMHvmLJQ3DaZjKQ74Cog72tuueQa6wlm1eeaELjgH4keLbSAczoM3T8P
	 XQSBp2NNqJkE4WvrW+IWtyhmWiwipmW0kvCXYSneSqDn5t9R9qpSR8/Iurgi65lurjkMJ
	 M/VX94kvKPQcTS1LnaauV/UEvav9LRA4e4Iw3YvatbYbgCLKqpfU/I2X/vw86zt7OkvO0
	 j1XGR7AQ1wayWqKeEAqg2PttrEyaCG4PYmImzwhtqHyKFGU/8l6rGAaINW035qHFrU1Ex
	 waWiVCdB1mx0k+vbfPimofek135ju/RZcT49HZUUZOQPqQLPO5/EzRKW4yXymsSYYww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="UP0G/9Bg";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796995212;
	bh=ks1U19L74F34lPNS5Odv8Oj8QIF1BD7u+JirfrwEolM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YqDK+9RACGag+F8dBlK9cazZrMd5NyizpRqXHuqLWi0nDEVOidk3UjlDupRt9cZc4
	 QSj6gPMep+lpEVJ10mEbLyXkwc8nDzFdeSh62zPTZK4PsRU3snAsww++HN0E5lMmlA
	 gf7eY48F6wdqObIyV1l7dHR2b++v3C5A16zEsWwU+eJWZqHrL21S4NoPS8d6ZdAmvV
	 Ib8Kgc7POL6QpDIbbN4/xqVGnz3xf1ATGbyDGRYPqfqLxoyPqp7rk23exIFMKUcu8S
	 KAlZWT6hUyd0LNctjPwd9h86SYHWAeXL9j81z3BxKtGq8xf7g5NyCbietoI1A6sdbi
	 HgCkGjOvjaycA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69C8F60AB2;
	Fri, 11 Dec 2026 13:20:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F9B7364
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:27:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 251596066C
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:27:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C86QcmFCh9sW for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:27:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E4BE760665
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52c; helo=mail-ed1-x52c.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=UP0G/9Bg
Received: from mail-ed1-x52c.google.com (mail-ed1-x52c.google.com
 [IPv6:2a00:1450:4864:20::52c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E4BE760665
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:27:16 +0000 (UTC)
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6b88aab58fdso64654a12.3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796984835; x=1797589635;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ks1U19L74F34lPNS5Odv8Oj8QIF1BD7u+JirfrwEolM=;
 b=UP0G/9Bg6FjMP1xPPrgCI0hr+m4CMUNF7nbYpwauOZtzPPNxEbGwJzNt251MIJGq8E
 H2lLwzFbZzDlRumI6FiNvJ0arWGgcgiYeoALXg9Pjdoj1P4N3J58+DSbxtQJfJa+GBYq
 4FqMIHGa2IgqD78DqfLKZK/+CrwR8vWQg8AWVhH6ZSejj/1117kzbgGx0zIxoLHn4sIS
 AXmHxo1G4/Sj/CodObKHYOen4Fvx9AIykdd4yFIqDEMWra8y1C2LwJMoipRV/ekRdjFB
 /Jkeii5zyYGPQMJFJaa40/OT0ePtZFeQX5KmUh8+H3oFBv91ykuwuKBMqXUd0/9IEsCZ
 O3QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796984835; x=1797589635;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ks1U19L74F34lPNS5Odv8Oj8QIF1BD7u+JirfrwEolM=;
 b=Brj0zbr1xgOZWLyKyH2dbMgGl4Y6gGmQ+buyVh/X2ea1RsfTitZjBnvm98LE9tbpgX
 wmREta3RW5EEg6nz0B4FdLfHBCLtcF/wfhOy6TmEPnWEUhTZLWiwUOIPlfpY7c/auZpH
 St9S4aO1HQlKfWdP5J0hXpN4hgnRPHVCHFkE7BxQKqgoZMqO7/gXqtaIrNtHIvt5Tdsp
 Oft69pskiYWm1B5NGu3Q6lCvhXdMn9nyFUXM2bQD/IgNzlY6qgcml6+OWlcl7tN13N/0
 g7oobs5l5zB/+dE/Q7p45p+UphShAyKCLdPaTRCT7d7rp3pG/NbC/C7QrRLHmYxpYzhR
 US+Q==
X-Gm-Message-State: AB4q+uE1g2HFTY65SPcn/cuaU/k7065/54f2XDv8JkC+MhP5j9hbPrqE
 X9lQTg4tr6WQSFdz8CNq4O7AzHALvRBJKGEujvPpzqTSqNggGYSeuMbJTxYfvjtIocs=
X-Gm-Gg: AZFdTZcCRt3540RqagtnkD5PjEtmJsTqKEu88dloSvp9uTa189Mz3gnRlKEuewz9VJV
 fkV8Hc82vrbIsy1B/izTjSLcbIvKXwbQwPG8KqBtdqv80BXdlT7lmQYAigcLeJLZyKGlRjC+brB
 5Tm0NSsrZzUfGKOuGMLOp7nzCVMgKgKixV2EHiQh2TZikBd3lVd5sJnwNGUSRxeHVEn2DYE+vlw
 HAuCwDpyh4EGV2hJwBQWfbf0UrcwN/7GWJi0DSf5G3yNmuXR9f6BqhuONiP3zSsmD3cICPRDflS
 eF4W74Wn7OBuOs5yi1VWOclEa1StfRZFJ8ka86kV4fWo01UikcCG2LDAkwVBg1RPcNSiqdBNiLA
 nnxN0fbHDmNrn51tjJzsgRLNIw7xAK9ysxXVLT3CkfnjWQuHBVwBFgt7dqRvu2MR/durCWnEcUc
 B97C7gtaI16RgNh4BKUrXSPidFNuFwwzJtapuu9C1Cjx4B8SsNzYdzTa82IZQsupyKiEFlPHUrb
 FK95F4DtZCGwQJb22J2HtZZiDwe94BfT7H0+FWIH7IEd16Vg+q1+Mh9eyRcz2yFcYwQ22Z/3JX5
 9Oqv9OtY3btZ+flJPqIBwIfSHcXB7ylEcF4FDPAGNVX/tCXWj7GK6zilJ700cA==
X-Received: by 2002:aa7:d149:0:b0:6b7:dace:635d with SMTP id
 4fb4d7f45d1cf-6c165cc0b10mr1449583a12.0.1796984834511; 
 Fri, 11 Dec 2026 02:27:14 -0800 (PST)
Received: from monster (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c160f25a59sm583481a12.35.2026.12.11.02.27.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:27:13 -0800 (PST)
Date: Fri, 11 Dec 2026 11:27:11 +0100
From: Anders Roxell <anders.roxell@linaro.org>
To: Tom Rini <trini@konsulko.com>, Marek Vasut <marek.vasut@mailbox.org>
Cc: u-boot@lists.u-boot-project.org, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com,
 mkorpershoek@kernel.org, love.kumar@amd.com,
 quentin.schulz@cherry.de, s-vadapalli@ti.com
Subject: Re: [PATCH v12 00/31] usb: dwc3: part 2, make the resynced code work
Message-ID: <axvP_8EIeHyWTVzU@monster>
References: <20261121115335.548142-1-anders.roxell@linaro.org>
 <79ec1874-3d7b-417e-87eb-efabafff9b75@mailbox.org>
 <20261124142923.GR3176972@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261124142923.GR3176972@bill-the-cat>
X-Mailman-Approved-At: Fri, 11 Dec 2026 13:20:09 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-24 08:29, Tom Rini wrote:
> On Mon, Nov 23, 2026 at 07:23:56PM +0100, Marek Vasut wrote:
> > On 11/21/26 12:53 PM, Anders Roxell wrote:
> > > Hi,
> > > 

[ ... ]

> > > 
> > > The branch has both parts [3].
> > > 
> > > [1] part one, subject: [PATCH v10 00/63] usb: dwc3: part 1, reset and
> > >      import from Linux v6.16
> > > [2] Jerome's adaptation work: https://lore.kernel.org/all/20251121153812.2076440-1-jerome.forissier@linaro.org/
> > > [3] https://github.com/roxell/u-boot/tree/usb_dwc3_sync_v12
> > > [4] v11 part two: https://lore.kernel.org/u-boot/20261107072224.3492260-1-anders.roxell@linaro.org/
> > I tried to pick them up for next, but the build failed due to oversize am62:
> > 
> > https://git.u-boot-project.org/u-boot/custodians/u-boot-usb/-/jobs/156214
> 
> I see two link failures, am65x_evm_r5_usbdfu which might be an issue
> with SPL Kconfig / Makefile logic, and imx6dl_mamoj which I don't know.

Hi Tom and Marek,

I rebased the series onto today's next and added two patches on top.
They fix the am65x_evm_r5_usbdfu and imx6dl_mamoj defconfigs, so CI
builds again. We talked quickly about them on IRC, I hope they make
sense.

Part 1 patch 15 changed a bit. Next already has 58ac309aa8c6 "usb:
dwc3: gadget: make Set Endpoint Configuration macros safe", so the
patch does not touch gadget.h anymore. That means part 1 v10 does not
apply with plain git am now. If you want, I can send both parts to the
list again as v13.

The branch is here:
https://github.com/roxell/u-boot/tree/usb_dwc3_sync_v13

Cheers,
Anders
