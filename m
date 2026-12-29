Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C9D606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bac21rUM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM104/aZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D2DC780D5E;
	Tue, 29 Dec 2026 14:25:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ccK4jo2YxrlA; Tue, 29 Dec 2026 14:25:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 181CA80D4F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554337;
	b=dnh6oIsNDu64CN7kHtadsqXlvCBAlAvP6O2P54sqXMzcajdud+XrzZ3liMa++l5ej9Yh
	 HXZlCYbi+8NxoKFeJ49IbLcR7/4Aa2gxEGGSc/O7FwTLPj1SpzMWVmfAL3VM1KZ5rBcr1
	 uizWYD0ZtC0iC99Vw5CDZpHMU4QVxgQKvOA8vzLNUDwcz/U/PT9tE/Yknoyq/w/LIzRBh
	 E9/YSfDei32Di9Eu6JhtNwRNM+AIwiYycFv9WRcAkeV8yDYRQAvRn3caDMFdNzaAA/i6i
	 o0y26nCd5tz3fCkZzY3obZjij51M6ux6ljhOQIRPTvsH6yaSMVXJL0qI7EiX32DRmDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554337;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ULUJcZ4XAowNYRAFWhbyqEFD8zB8E+NtUWwC0wlZy7Y=;
	b=Oik4l8CCZxUQAN39COJBAD1M2soH8mNHQpUU5sl8oT0mOjQVmNVsYGS7FkNpmCHStolH
	 DyXGfbU9iy1i7ytOmflTxOkrcMd6nvl2XPNeCpgnxxwOJHmtDIlPCLR1LKYhjBevsEhsL
	 J9+Gvrizqeve3p46jwETgdetaGSOheMgkus2iQfdZ8jRAoPIVfD5zqk6y+fDh4UAdixAG
	 cL91qJzslCQtOgfokpbf9CH9dJC0+hQBP4xKyXhlv8pyUccXd6UOzcHDQ+Uyn2Esdq99C
	 OTgn+js8IRddXKobpiItVEZBWkMlW5ODWNi0EO1iK5jxR5zNiPXIeFfqb+2PWqmKzaA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554337;
	bh=ULUJcZ4XAowNYRAFWhbyqEFD8zB8E+NtUWwC0wlZy7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bac21rUMkaugCUXFjxUIS3hX3kYIzbX1w7GOmeBl47vomz+R1KDnRcNn7fVn4FSYm
	 TJIH3BkmMUB2mVQGFZmt7NKTi9eT8K7CHUQ2OZmC+19ehxPTly9dh7vvFptQnapq1D
	 cnrbC+R0kqLrypSOsO22e1MKNCS+5r2CUtezAC5+iQ277/tKogVULK+jaGLd/slnvX
	 zpl7oBn3LqtdF8cBT92ayIxbz97zoVx4YakNojtB3m1JVE4aWq98mID1GUQjO2XL67
	 dqvbfoLDVRmKR48fMrTgTVIWjcIz7m3pLVIqrh5NR5okMA0lfpfn3CBUVfQQ9EE2Py
	 Ng3//IpClgzTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 181CA80D4F;
	Tue, 29 Dec 2026 14:25:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C70C43
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:15:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0DCFC4030A
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:15:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G39CXy5B6opl for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 12:15:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1192640305
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:30::8"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:1450:4864:30::8;
 helo=mail-wr2-x08.google.com; envelope-from=alex092lap@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LM104/aZ
Received: from mail-wr2-x08.google.com (mail-wr2-x08.google.com
 [IPv6:2a00:1450:4864:30::8])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1192640305
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:15:20 +0000 (UTC)
Received: by mail-wr2-x08.google.com with SMTP id
 ffacd0b85a97d-4a4afca056bso516390f8f.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 04:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798546519; x=1799151319;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ULUJcZ4XAowNYRAFWhbyqEFD8zB8E+NtUWwC0wlZy7Y=;
 b=LM104/aZ29/wuz0uFG1vygI+cMg1WzZbv61XbITo5NBUzG/inqar2UfevnY4gWC1K+
 8jx8PTOkjsgMDRGpUQidPuKbgMKcnSVs3lsuDY2n/GFB/QjpPa00FVtvsPngQByZ9m3L
 2vYyOc+/nDIKxHiQIVB52VWs/uwxbCFrzj8n773c7aaP4hSKPATGBhofq43sJZywxMky
 GlsjCat41ySD9rieyhFjq6vkYlViIjl8ajdB9ZlxZBs1c7UHwBIPQdTPDxykrWdKp8jU
 zz+H92WUGXDzr2WbwtpcMc0B66SKfCExDO9UgdXr0KCwg+Kiu0dB3rGlQ3rR5/UXeehB
 ua3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798546519; x=1799151319;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ULUJcZ4XAowNYRAFWhbyqEFD8zB8E+NtUWwC0wlZy7Y=;
 b=kkW79By7LuOuWofUPxHEVm6LvyktpG2UoWni+Lc0Q1ZQpaGwj3zICnVFI0meUvdmTl
 j3HpOQU5RDydNK8pw1FYxvoPaJNbepvHcvacRAktsQER9eiJ8mg2Ekm97/Ox6DDJIvqy
 ZPY9QYgp/EMAe5YAwbfQcaiIVSzi5xLayAls8nO/XSyZm9TxpMXO1tKa/GDUsjir+XaP
 haU13MjOJIBqzKLpvLz2dmbhpmPzG2FpECxsFzBODsQYYxoWAIIj96SPvmH6wp6RYDH5
 9Tn0WtLNt/DgVc0xZTZ8c9s+CQjspwOpoP4wmT3udzD11YnP8/KYpktJeVH/ScxdyxzA
 JDsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHEAJ+7SwBJMAI03KaskOrlHUqXmdvqVKgdA5gH1oNZn/y/Mti7pisqRon8ienKsmO7wYrPfYc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG7AYVX3gZ+pq69oOhJXXvucid2fQ8lMp2LVS4alymIHAcQ8xbv
 yE0UsZmLxgwXqIauaYSEkDyNz9KZo0RsXPBVUx6t0XGAYaMEonn0UDjJ
X-Gm-Gg: AZFdTZfJT/GdYMhL+VboKebMzL4ktozmgHsV98mZNXaQH8UmM31h2gEZ6XSaLbeAwzW
 K4yDOiv07taVsEjNUDpTdLKql1/SLeX5ntIkM+V8s4mqWz0hVcgVdQeq0iMfsfjHNvCXEN+JOvT
 1eOYiheK5bBbx00jsAyAkdamRKrNoQBI+bnOu6/3ekyyn0GuYrtMZ8X3qu4dgDy+OGIA7awmE6P
 aYg3Vomb2jlP3nRtDod9m73uykpik3eYYOyoC/JVByNKN2iANdOUITWXFfOQOTJWzdWv6v6hLhl
 3bfNMfAErLKTR7WZwR9DFbbapMcpUWfpKBCjEQqhm2DWKMq3qFRdQGzni8UYmroUiF0A1+mqBo6
 /C5Rfv/2P0Ph+UJZY3dDKvN7wlYRy6qduWtQSNWsWKZvYdw1xLe8TyAOCVLuGqU8xtFGhnyn88R
 zUe8m+DCxNvpIVKuW43grQtkukLxbzJ3Zy3v/WaBcJzSrYvIdpDUPTH5Zfm0n7gGjTr+a6g8WTK
 Rn1/QKcQvsi+SEPO6JD94OkWc+Ho8NQsXgupvAJV15PwWfzb+GX6xPTWWCpqIDrn/uoauq5ctFy
 YwOR5A3qVSVvJcNKPsBrL5me1NeTBBcdp/lcKeBNdna5/YeWHBAOTIDF1/JSMBnKPaZQnlWjQ/c
 7fva2fBtwkA1nybnDq7vbliVuyOth3u/J
X-Received: by 2002:a5d:5f48:0:b0:4f1:6f40:9604 with SMTP id
 ffacd0b85a97d-4f16f4096edmr6681029f8f.8.1798546518489; 
 Tue, 29 Dec 2026 04:15:18 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f135d086desm43693802f8f.32.2026.12.29.04.15.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 04:15:18 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org
Cc: trini@konsulko.com, andre.przywara@arm.com, daniel@makrotopia.org,
 peng.fan@nxp.com, neil.armstrong@linaro.org, dlan@gentoo.org,
 dlan@kernel.org, enzo.adriano.code@gmail.com, junhui.liu@pigmoral.tech,
 hdegoede@redhat.com, ilias.apalodimas@linaro.org, jh80.chung@samsung.com,
 lukma@nabladev.com, tanmay.kathpalia@altera.com,
 linux-sunxi@lists.linux.dev, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 19/26] sunxi: dram: a733: Add Allwinner A733 LPDDR5 DRAM
 driver
Date: Tue, 29 Dec 2026 14:15:15 +0200
Message-ID: <20261229121515.1322604-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113023236.569054-20-alastair@d-silva.org>
References: <20261113023236.569054-20-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:57 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

Good news first: your RAM training works on my 8 GB Orange Pi 4 Pro. I
booted the SPL over FEL, with a few local changes, and all 8 GB passed a
full write/read test with no errors.

I ran into a few things on the way:

- The size comes out as 10 GB. My board has x8 dies, so MR8 has one byte
  per die: I get 0x5450 on rank 0 and 0x5050 on rank 1. mctl_read_mr()
  only uses the upper byte. Taking the smaller of the two gives the
  right 8 GB.

- Sometimes the SPL hangs before it prints anything. The boot ROM leaves
  interrupts on, and if USB has one pending, the core never gets into
  WFI and the RMR reset doesn't happen. With a short delay before the
  switch it hung 3 out of 3 times. After clearing ICC_IGRPEN1 right
  after it's stashed in boot0.h, 5 out of 5 were fine. The A523 uses the
  same code, so it might have this too, but I can't test that.

- Some of the RAM settings look like they're for another board. boot0
  uses these on mine:

    0a13001c = 1f1f0808, 0a130004 = 3f18 (one more row bit)
    MR11 = 1b, MR14/15 = 1d, MR17 = 86/ae
    byte 0x1c of the message block = 0f
    ca_vref_rank0/1 = 33/37

  and a few timings are one clock longer. I used the boot0 values and
  didn't try yours, but with one row bit less I'd expect half of the RAM
  to be an alias.

- boot0 turns on VDDQ (DCDC6) last, after DCDC7 and ELDO1. The SPL does
  it first, and it carries on with the RAM if the PMIC setup fails.

- sun60i_a733_dmc_clock_setup() writes PRCM 0x310/0x314. boot0 doesn't
  touch those, and training works fine without it.

What size and which RAM chips does your board have? If it's x16 dies,
the settings probably need to depend on that.

I can send patches for any of these if that helps.

Thanks,
Alexander
