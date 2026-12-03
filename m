Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B695606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 21:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vFkDumUO;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Iqmgi23i
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 52408860D5;
	Thu,  3 Dec 2026 21:34:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ViJhG8uIJwEs; Thu,  3 Dec 2026 21:34:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 95C09854DC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796333677;
	b=DAmzS8Xwa09kxVNtaJ93W4B0aDzYCxe/a4Lo1zxWiyIRw+vDYzM3DjyXH4UamQusIdi8
	 9CvCkDutJPDhvHtQlRiFnKJ1eLXflDCVtG6FHazVnE7flj6QE9qxNtKUBjQFhcxI38mLl
	 hkJmXvDn9UAys99btTCkZDhnzS4bwlu756F6lxrNTvsGn8RxBUMZxApLwrvVTaSTb9kix
	 SaNajhtRcXbo9M/exB02iUTXPthToSt+9ydQUsMUE4ypi0Af1yhMO1rrfQT6fJGIQtvxQ
	 zVJxEZ0/CwPs+76gZPDlMtYk/WCS1LwqLljjfRNhhWr+Zeu0oV6u5NZ0K9Ri/IPJU1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796333677;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=YVCosc1fiEm3hrBRKnBDRrDVIW5xcuWuuLoTrLVj0uI=;
	b=rsgBc0kfNE6VmmybNlRshwl3j0H4UbPWXKOPlgKMhr1VxhTJVRuhETaQDL9yBkrvTkfd
	 Wl+C0Vye8ZlYJJFQH+1gWGIX7cPSCqXNptRoq7iQKb2vmcfkkh+ZAZ/02Ar/lIORCcgWo
	 a9dcIEE+POor1ftpbQka90SdG8R2MEBdlX3BbwT/DyYwXhw9ooB+6e+915NwOHCT8SnaR
	 Vi8pA5AruTp4BEULkBQnzQEJUvyaDJy/lLFDHz3ZaEDVhzPUWpnokrFoKn7yPiLQBLqdD
	 DWV17v0uCANro7/HwxsNXxv/NOedp0jo44YVbnt1qtKMUjb/KvVga0z23gl9uD1T2Hg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Iqmgi23i;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796333677;
	bh=YVCosc1fiEm3hrBRKnBDRrDVIW5xcuWuuLoTrLVj0uI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vFkDumUOpsEoM5UZVZgtAj0AezlC/oDMZ3XPcI93eLLLU/GnwZ6s31zrRcor+dNxI
	 Wa+Knjscq5qDYihLHr1lcXEUzsX4kfKXHpvPZpZ1VYkRfMPDyVMN+6TNwR0bGs1sSZ
	 fBMM06Z8fYZOqSLYD8by7py3+Oa0TkXkHE7Yd4SMkldYP+P3zMAoWxBBPAIjJfH4eB
	 m/SlLVVWHonSUdD8/V9a2btxk48OXCGCOeeQ9902pC9hVWoikTKCRxVhj/3NALhHvl
	 IyTpJJqCt1q3xdppXLInbiXrfMtWOa9jOv2/2Q3m80aQmC8mzyHC1DjfD8Q+8YnLmW
	 IaIZmT7lo9OqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 95C09854DC;
	Thu,  3 Dec 2026 21:34:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EFBD92FF
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:34:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E147A855BD
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:34:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qVNC6TfBiU-K for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 21:34:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2CFBD85466
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=Iqmgi23i
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2CFBD85466
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:34:34 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-862a5b64755so183981a34.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 13:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796333673; x=1796938473;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YVCosc1fiEm3hrBRKnBDRrDVIW5xcuWuuLoTrLVj0uI=;
 b=Iqmgi23ibUzIWxPG1KYQ2l8OV/ZUabFiZSUeJTUSN11l1vgpzM5mGvvoMxGDmnl5dt
 Y0q4p35d/ytWRojy8tno1+CZJ3beDS3zpx8/VKzXFN5llAk5U2DKtMyGpPpoc/rnzUA8
 FYa0ppCNkUAirbmeaoZxMRxGi76uyrr82zOUE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796333673; x=1796938473;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YVCosc1fiEm3hrBRKnBDRrDVIW5xcuWuuLoTrLVj0uI=;
 b=SSmnCHHkRsDHWtBxSZ5iif5DlsErcgyM8LfX/OIopf9nh6O+7Igw/5xML94dquuX18
 Eqglj7ph0BfwfpszuDKePSCeXyglHtfgJol16JXfUkQ8qzqS+tLgGyikHg2jJfRF5sCr
 mhJ2CdK7n8v679GDYZ64wYx8jjIGpvvnzXW+s8IiKLYtkIu7kc8BanudY0nu76R7gQtW
 qZV7LV7p3HLMT7Dq4Ye3ORY2/2S2c2rTzqqxq82qOvrl97DarPpIBcEGceDKDPoKnjhX
 TGKmorXohKvrR1UNPqGM2y9q6RYLHy+uCsLkXEt3bOnhIdoZ8eeL62tmamnqa+0FFyou
 ppqQ==
X-Gm-Message-State: APuU4Z+94FJN/W2zijffcBU2HBs2CNHSTe3IHgRHgBmhi9KlaQtGt7HE
 vFjnusp9N49IPg7gb9lFSHW0QiosydRdTIjCXxLeDg0p59Xpop3zPz0RKjXf4OhM37bJihScedj
 hXdvn5ZE22esj
X-Gm-Gg: AZFdTZehx+0iSaiOzcco0At554Oz9mpS8mOTvgHI8DsrJqWjJ+r2WlMy1BJ+ntMvMdY
 4AD7hHNieXHsDqEOvgsJGHuBg2f8lSdYV2A3Qou+emZaaliuPQAEVXr+f57mr4F+BBtPZ7bmtaj
 L28sxOkB/c3OeElcjxouECqjoBHrMF/1tZGpC5DJR1ScoVKNHtO6e7t1JDdbipejPg65zTAtAHe
 WuBj1SJrMErFgcRYUUQY5vpREX/kRxiw1sWp0iTCT0E+pL4F5mC1Nl83ihHyjINgYL31BHZSP0n
 ufWiCXRg6deelEYI9PO4ZD03+MYkph+KrLJ6x1Sr0pNLR4lET4tcybN7Iuaz7iOuL1DQDfRErPN
 KRhRQojjSSyBAAV6B0f0sGgXTzTopoxh/8cUlF9EQ3aOf50QcHBpDpIzzFsT/Z3xPXgRTFA5Kn7
 LLWTcCystRlWVpbAFaasgb6M+aWTH27vFlLysRcpCrNuq8Ht72DpWSL6MR8mXtaSXRnc10PIUiH
 LKXej3ZYu+C/XKmrymIpQ0KusarIp1tQd7eUO5HY/DOs73qAaRfLm2M0X6JVvXuuVpIo4huN4JQ
 VEKCaUOSvABLKlkrUG8B+6pBOM9r/g8j95fOaR57V5iC6QwdAJw2TmA29Rm/tg+i8vkFJRD0IQ5
 1DmGa97a8dqWQfhAdF0NN8884aS9aBC2g9ArZ/seMCo27SgT+8OI3ho3eLrKzuboMBD/YYkJi2k
 RcBrbfYOCZbOBQtM78V5RXYmJvu4aCRA==
X-Received: by 2002:a05:6830:25d1:b0:862:c9e8:5776 with SMTP id
 46e09a7af769-863f89e1a0fmr89026a34.9.1796333673423; 
 Thu, 03 Dec 2026 13:34:33 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f8313e75sm176617a34.18.2026.12.03.13.34.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 13:34:32 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 David Lechner <dlechner@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Julien Stephan <jstephan@baylibre.com>, Carlo Caione <ccaione@baylibre.com>
In-Reply-To: <20261104-spl-bloblist-pass-regs-v2-0-3126de1b77e9@baylibre.com>
References: <20261104-spl-bloblist-pass-regs-v2-0-3126de1b77e9@baylibre.com>
Subject: Re: (subset) [PATCH v2 0/4] spl: pass the bloblist to the next
 phase in registers
Message-Id: <179633367239.1809369.15646276767495370738.b4-ty@konsulko.com>
Date: Thu, 03 Dec 2026 15:34:32 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 04 Nov 2026 15:51:53 -0600, David Lechner wrote:

> U-Boot proper already accepts a bloblist passed in registers with the
> register conventions of the Firmware Handoff spec, but SPL has no way to
> pass its own bloblist on like this. The only option today is
> BLOBLIST_FIXED, which needs every phase to agree on a fixed address.
> 
> This series adds config SPL_BLOBLIST_PASS_REGS. With it, SPL works out
> the register values once, right after it finishes the bloblist, and the
> default jump_to_image() passes them to the next phase. When SPL starts
> BL31 (SPL_ATF), the bloblist is passed to BL33 the same way, through the
> BL33 entry point arguments.
> 
> [...]

Applied to u-boot/next, thanks!

[1/4] bloblist: add bloblist_get_reg_conv()
      commit: 68a59e2fdd050ca6c5e164526ab3c2edb19f13e1
[2/4] arm: add xferlist_to_boot_arg()
      commit: a672e97e76900cac2ffa557876e71bf8e9e9e58d
[3/4] spl: optionally pass the bloblist to the next phase in registers
      commit: a08d716b31ef57525abd5212f16837d76175a9f3
[4/4] spl: atf: pass the bloblist to BL33 in registers
      commit: 5cf10ca6d6fc30c9c5f5242b5f37d46fb0587a84
-- 
Tom


