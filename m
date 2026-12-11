Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECD5606A325
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 03:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cgDBhBGb;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=AQmfjLUt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 067A060671;
	Fri, 11 Dec 2026 03:53:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ONT-tFil_JFN; Fri, 11 Dec 2026 03:53:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 20D1B606F1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796961203;
	b=GgM2EaRdk2O0+3g+RoK70PGUNWIYytOHOdv70pEJcWExRPV/rto8+PtzD/wVeNZeu9B7
	 qxMm+bKZBlR9aKoUom09dTNp92wRYvDKCSWp+Bh68ZPbpEIoRryxf5xtCL5Vb+K/cgUIC
	 HQqzC8FPqc0kS9XU+1KeXNpG/3szWy6LZCBLnwcdDeiJWWXfXQiLSzPFbdl4lz/MRVUMD
	 8fcRw3ZKUAo0uB1KgHjJw2s633RGo4DtEZU0mqohZA3/5Y14MbJ48BlnqSC9KICxMkwA8
	 X5QvKWPGG/YruWqkYrL7oxTyNa3z07rqHlzXhAtgTdP5DLUs1ovgq3QrJvpdey21pmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961203;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=SbKNaB56AXvShwWJ1r9rdDwv34UuyoA5SmESFjWE/V0=;
	b=qYbo4eU38Pub72f+ha1KL1wH6gatG6UZaDSIdQzGwJAB6/QzQ+SDIwmwDUJiPW6f2jpE
	 naNRRjaTShKfpN1wbVXQx1M7NpGLZzq5rW1FDSc8mcMcoauLNtJ9PnOmdtO/wjd4dg+t6
	 IqxiIm8GWjNnUW+Shk6E/n26rzSz1WMy/03IECGY45/PVsZEIRqXXgFAaZp3hg2sr6UPa
	 5jNuM/79jb3SLaLq4+DMpKJNrGjcBfUUbFjATGDB5nUBDyDc4MWI6sfBdiWePyjVBEOLi
	 rgQR59AExi2d+lsuhfAO7MF9OFto1IukVWiQFAGms1iLDCWrAMrmkl3YcVVsIP8hg8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796961203;
	bh=SbKNaB56AXvShwWJ1r9rdDwv34UuyoA5SmESFjWE/V0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cgDBhBGbd/NboLy6cMMd8q6eiMndSOJLy5l2JO2NmiyXhDcHWMBkACjDgn4AFlgPK
	 aP0xmIcb52ao1qFOZu1T0hUW8YdNf9dhZ9YqLOrHDMMdLDiD6uKV34RVzTbsBMA3kn
	 tKNDYhUe3+uilOGXbCgAhrZ4TDOv5F2xDnooO06sU58RqYtHw0kQcJO5uAMt9KKEFg
	 MwDXVnhKmJ9Ei8YBHNN1IwvqVzU7Ye7tdacafeZgA45gefTtCb1yHwPYTuT5BBowxE
	 ZkEoOayOY1h2CIqtMZXY2ui0fqT0JLz/OA0wpDWvRk/jVVKO52//wokMwaBet14XlL
	 NuvgX0dAw1myg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20D1B606F1;
	Fri, 11 Dec 2026 03:53:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 297B5426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 27572400EC
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d_mLkE500cFR for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 03:53:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4C16B40680
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122f; helo=mail-dl1-x122f.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=AQmfjLUt
Received: from mail-dl1-x122f.google.com (mail-dl1-x122f.google.com
 [IPv6:2607:f8b0:4864:20::122f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4C16B40680
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:15 +0000 (UTC)
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1b5d5fdefe2so853408c88.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 19:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796961195; x=1797565995;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SbKNaB56AXvShwWJ1r9rdDwv34UuyoA5SmESFjWE/V0=;
 b=AQmfjLUtgxXuvCY0F2kCcJnRRMz/kGqrKJIqHZffbFHwIhXmmbwUBu3StHcyzXS0Wi
 rDWqQTeuBtko5fWgdWW4DNwUZ2fxTZ1TLrNajTvOB8G29i/4z1k6nq0V8PtuHIuGGBCs
 u41ZacHr6K4oExtiDCxM1zMzb4rZIARYZLi+qqN8OLJISQem0d41ADOSDj6KnL5lngwq
 Ikd6+WkIQYV4vnqrHBeabRupaQE+Ta4O2IwW+dU77w2pmKIia9gdSFumDBBq+iZHRuUx
 1jHq515dLHYanYTepYeF8XZv7M7Fvv5KrweP3LZ0y4EOPINvwil3mtIDqeq2uGVUDI3x
 YGpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796961195; x=1797565995;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SbKNaB56AXvShwWJ1r9rdDwv34UuyoA5SmESFjWE/V0=;
 b=N8LfDDUfMxdXA8aEpkYV+v8fzaTxnZSpv1NSZ1vXbnhDX1cuXXhqA70t0H1rRQ7Zw9
 yfcI8pPyDvtXELYxY82gBP4TY66mHSyY6z/F+AsPBRgmVu/2EyNYqE2i6PG5+HY5oymh
 osoyP+GdHC9kEXBztJNazivhIW5LvbJbZISnolyip+XhfDkKZNt4w9B78UceUykYoG30
 bCa/wp5GQV42Uf0pDKpVsqQEJXM2p94nW5yKPwSGJMyTciU1y/ViX4FSwH4w1nvkqqki
 qhc27bqm2GgsqJZxgM5gMmuTT2uBYEwPwJVI0uGqias+g6xXyT+rImVabc3YNHheC08s
 FkdQ==
X-Gm-Message-State: APuU4Z96Dg3pe/xxjsTAsz81Du599sthb+monSHHMCMBdqufvpxgWFUr
 UBdqrJrlKdBgPPh1lWJTHnAeiKVL03XhdFmltKbQC9dtRpn712B7+nYGu3aP5oUmXktUaDzOPyG
 H4PxRBIqS/A47Gj0zMHLrJ1mxd3WKuiIlZClqILuLuJxPAHcZblDS3WBC7TLtyHAO/lV3Xg7gEg
 F8L7aPDEj4F0A0gnppwpmh4D4yjYirUwv5/+GevdO0AciTzNxhnVG5KDF3
X-Gm-Gg: AZFdTZcQmFkGZ4Tbd+NqemrxpZD1uvEg20y6yePmanPv4kvQuCqP6DdBk4aqZEwd54u
 /ngLDbbne6LEVBMUE9WJiIy+DHuyE2xW2lrNvPc0dJaQp7EuwFTCHHJQJ4vvT6784bj2rPlnGS4
 PLZhRj7aBaYZoF8uKXCarzepZ1PEULC8j9/yClFELe/ZHlzHI7la+5bd5wtfrwM+7qIRip1f5Nd
 +xbvylJIwA8UVTUOHQBpcSigJgqI7JrTL6TEWsiv9GIRWyWysgicJMh+RXhonSjcFd8dzE4MIR/
 8UWn4eVLbuAVpPXqz+kaa3pEO5sDVdjHPIGlSXJNBdb80/gvKGOZ4lebLBAM9bxvDKV3ZDxI45D
 op1wJumMDF46qrLIl0rvScWwX1nw527IcPBP/bbVYKzKpGwzEAB5rmiQA6aI1lu5FAbi3FdtpdA
 nttVx2z2OHrIlHkGWxAQaqwtHsongLpKhFFfZwtusGF3tc/aJMqn4xnVDuo/MZcDAXZE3z1bySG
 psFsaECWAm/D5oGfDn6JfabRLaQ81GdmHwleU+/3emn0JUoWlDKxrlPbknGxjKY7pMsMHEsms7z
 7F0Wps2mFOVM2fn5M3egHvnV0CroJeuOFkI4J7DT9XBx
X-Received: by 2002:a05:7023:c9dc:10b0:1b6:195b:e76d with SMTP id
 a92af1059eb24-1b6195bf0dcmr139679c88.22.1796961194602; 
 Thu, 10 Dec 2026 19:53:14 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618c54848sm1135605c88.15.2026.12.10.19.53.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 19:53:14 -0800 (PST)
From: Leo Yu-Chi Liang <leo.liang@sifive.com>
To: u-boot@lists.u-boot-project.org,
 Jamie Gibbons <jamie.gibbons@microchip.com>
Cc: Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Valentina Fernandez Alanis <valentina.fernandezalanis@microchip.com>,
 Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>,
 Yao Zi <me@ziyao.cc>
Subject: Re: [PATCH 0/6] microchip: mpfs_generic: post-2026.07 cleanups and SD
 card fix
Date: Thu, 10 Dec 2026 19:52:53 -0800
Message-ID: <179696098146.1299324.857561100085460726.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207102247.66878-1-jamie.gibbons@microchip.com>
References: <20261207102247.66878-1-jamie.gibbons@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 07 Dec 2026 10:22:41 +0000, Jamie Gibbons wrote:
> This series contains a handful of cleanups for the Microchip PolarFire
> SoC (MPFS) generic board support, along with a small fix for SD card
> boot on the Icicle Kit.
> 
> Patches 1-2 drop leftovers from the move to the upstream Linux device
> trees:
>  - Remove CONFIG_SYS_MEM_TOP_HIDE from the defconfig, as the device tree
>    now takes care of reserving that memory.
>  - Remove the stale mpfs-icicle-kit.dtb entry from
>    arch/riscv/dts/Makefile. The dts is no longer in that directory, so the
>    line is redundant and can cause build errors when the DTB isn't
>    present.
> 
> [...]

Applied to u-boot-riscv/riscv-features-for-next, thanks!

[1/6] configs: remove SYS_MEM_TOP_HIDE address
      commit: 3857e6c42cfd0d77c1ee46c95a87d6f84dce52d5
[2/6] riscv: dts: remove dtb build for Microchip Icicle target
      commit: 371653bdc92a906c080b8b660f8d73245c7f6ab3
[3/6] board: microchip: mpfs_generic: add system controller config ifdefs
      commit: e06a09b6a491dc06a0be0cee253a46e5e28595d8
[4/6] riscv: cpu: mpfs: enable MPFS RNG support
      commit: 9b926b1bd44cdeca20aabc598ac40f7b5f32cb7a
[5/6] configs: microchip_mpfs_generic: remove RNG configs
      commit: c13dfebb4b3ea36c364e5c14c9300d6f955b6051
[6/6] configs: microchip_mpfs_generic: enable MMC I/O voltage switching and UHS support
      commit: 6e33afb5f7977d72d4763feb3fdd9752326aa218

Best regards,
-- 
Leo Yu-Chi Liang <leo.liang@sifive.com>
