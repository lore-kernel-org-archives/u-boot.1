Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4F6606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 22:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gYnmTqQN;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Q5i8CqbW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B418A83C31;
	Fri,  4 Dec 2026 22:19:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WxPQtIfkmn-P; Fri,  4 Dec 2026 22:19:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 099B183C32
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796422761;
	b=B4oX8oCrPliJbdHIoPnIbhE2fmsL4vJrFYI42efK9i4T654xHbEul6VzwUhe0VKd6N4U
	 DPOcEAr6xOwHdHAuaPpyPRs6B/G8vhMpiqBrW5gvjd5+shIfw5Y3F/fCfADtrZ73VTDA2
	 3WuR8a8uEsYtlvDfTmOoRFFv6Opvk8fbOdG62T5qkalB9IxOmpywTn0w/E5cAHk3Baj5O
	 7RD/JGXs79qUl3B6lYGCDHgvY1vbn2QTT1ajapOlzDQQzTIvr9e8CVKWI3YRYtUH+ETBF
	 hrRvpQSNseQhpUCSbk0o0kpcY8mJUMONugwb/pIUvWpzh41npTYBH4OsD5NLTkFGSzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422761;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=oMp7/fECsyMZWG+afdWx2C0q5DxB1ZhrqSd1v50M5vE=;
	b=DOMVlDwxuUQFZXv2bUBrFSLpmWOTcwCP5TPrXP3IJ/CudHTsX4s0THR7qeZ5Btq6XwKO
	 7eHKIgrjKPg6PSXIvZJ3s7wxDm04MyZqstzTqwP7Lrcql7Jjb+TvG/6MGUJ7kXcaW21N0
	 xlGJe7C7AOnisdohECb9V+dzpgj7jeIXIkbL3o5r6koaQMei0iVgvghBzHE7A3CNXMm/J
	 OhPSf/yEBBWviohsp35u8Tey7aqKgeXbVdErLTCzLZXt1LzeV01o76WXk1wlLuW2prEv9
	 r7acqS2VB9CefWlCi2YQRa8QgIIOFTsQxfBo5VuD8GSzjEIaLYEUa/EkXlWEKR+K6Tw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796422761;
	bh=oMp7/fECsyMZWG+afdWx2C0q5DxB1ZhrqSd1v50M5vE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gYnmTqQNFx6jMNyVEz7lRNUBeTUN7XHK06KpQHeWVh4XHEXyJ7VRv8W3pCbayRhVn
	 6C8ta96hvJEURmrBnzm60wrd9eUwHVpLuqmXfPnSpXHE0HDCLpl6AfjtCbB4zbQzkZ
	 IYuJmnURWEnzgD5BiYN6u0wWjLfmu4GzC+JQZX1unhYwzkfgapebJJMI6RNA3SD8jw
	 rxt6v09u1ja7Dmyh4HUhgkytcPNf7AbalFP5nXphLutmVyAE/wjla+b/oqCzNFFhlu
	 xniNRHaBXwInMHsRyl9YjMkXAbaSZyvNs9cXzGNzYj719vCADU8Y39eMIhkQug1CC2
	 g0CI73x8Xau7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 099B183C32;
	Fri,  4 Dec 2026 22:19:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EFF87E0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D5A26608B8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ffeDTpyZcxG8 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 22:19:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CDCB260640
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=Q5i8CqbW
Received: from mail-oa1-x2c.google.com (mail-oa1-x2c.google.com
 [IPv6:2001:4860:4864:20::2c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CDCB260640
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:15 +0000 (UTC)
Received: by mail-oa1-x2c.google.com with SMTP id
 586e51a60fabf-4b8587b395aso919710fac.3
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 14:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796422754; x=1797027554;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oMp7/fECsyMZWG+afdWx2C0q5DxB1ZhrqSd1v50M5vE=;
 b=Q5i8CqbW13mpK6R1eOIoXHaAuoMN6wQwvz+QyxfvPiiSAhp7HG55TkhyySGfZBZ0yf
 bOW+8ML+cAfuSVTgFdI3Cl7YW+JJuPVavwGuHQ+cYu0X5sdGWuwUbBTGerJx3G7kevnH
 LnuiP0tnFK/uGiU4p9PzpUvUZINQ5V3wX5Sxk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796422754; x=1797027554;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oMp7/fECsyMZWG+afdWx2C0q5DxB1ZhrqSd1v50M5vE=;
 b=UrcrUcqw/OHQCTDArfgGcFYbCjzE0V1V7nfoLX5VD3Cimz6PZFj2Dx9RAcUhOBQOW9
 6EzQ8eqT9983lvJB557W8w0CrecUVTtqSu+snLbSzlrapoBTI/NBwb/2ZCCn3uVdFLIA
 7T131ltZntaZjQGave3PRDpgmRi3/cM3TGri7ewO/uyBvYvInnrkntbNZ3NsvJNR/HAe
 vAb5KhNmnYSuvP35tEZjnpRB+vJjjnVBfIyRacYalubf5+7267NpLF1I8gY/yFrWmTv5
 AUDAlVPRS8uAUurkaQLgQhGx5yDuoWCZpr77O6UWns69iCNApXV7m5dqciA4k8JaPF5A
 E4hg==
X-Gm-Message-State: AB4q+uGV2JJzAvcEOM7Hjw/FFuR4YH/jKuzAtrZ3FnuMGVUq9bkUP9i5
 rfcylLSF2h+CdRWU73ypxylkngVbAn9b9loUSQeDNqUmSJR710aSCxu91b/QcxpIuNQ=
X-Gm-Gg: AZFdTZenksWXL9uskfj1V2L7Y3X4rUvNhBgtCk2GZoieJSHyCLh3N1BPzduYI83MluU
 IRMOX4NSw1Se61s5rgyoRiBT9H1RJkmEIIcDBIthW4Wj+P1vtD+TG+XLNZoH5QNJJZYtZzP5s8Y
 OzqyXtsfKGOQeZfK5gX66tyZL/g5LQswGseAcO36KrIh+lMC60OSqutdPGBuDEuvZypfQC1trR6
 Axi/JxP25WaIauhT0q9VYXdUDTRpiZLXUuTyFDL7uYFzKNKq4DlsUYHOA+S6OmW5QPO2svo2g3l
 EqvX+aG/o/y31O9AbAK9GNLJG9HkEvuFY/CNCuxFQXqFzOaSeoviVIO++kVme6zxIij2rdtVrHD
 eEXX47/bAXbs+jcFD+BcDpYCOuytthGhyzfib/9AnwUNPptnqmzykiC2SEeHby059kHRpzJSwu0
 ruEHqirPyN+uieLcXq2XJf/13A9NALGvdy9Y2fzVAtXmpK/S51N5fHxNdRWwST/hbGrdD/Aal0P
 Pywj2iXW+1cVacHrACwlpFAYAuQIQpF026fN5X9DZOHXOLYdqeA9QJLYC+CFi97uT+3VIr01lXJ
 tBb0Nd/U+dRkAdJqJZwBTQGZtRxSlAew4BQkPW+FRHXuJ1yIe5n6OWvxIYnb/GVWtUw3EKymylZ
 UwL3/tnaMoIYGdLtE/ITmncbzx8ucxVah/TlhZFy48cZginwOH9CdiWQketKh5kVOhl8R55HstU
 L5AaPpIsKpMC5IGekzoKLLanGFUV7YZA==
X-Received: by 2002:a05:6870:c2af:b0:4e3:a4e9:be85 with SMTP id
 586e51a60fabf-4e3d6eeb179mr3009126fac.38.1796422754506; 
 Fri, 04 Dec 2026 14:19:14 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm2344048fac.13.2026.12.04.14.19.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 14:19:13 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Fabio Estevam <festevam@gmail.com>, Liviu Dudau <liviu.dudau@foss.arm.com>, 
 Peng Fan <peng.fan@nxp.com>, Simon Glass <sjg@chromium.org>, 
 Stefano Babic <sbabic@nabladev.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
 Thierry Reding <treding@nvidia.com>
In-Reply-To: <20261116173918.3488067-1-marek.vasut+renesas@mailbox.org>
References: <20261116173918.3488067-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] misc: Constify driver ops
Message-Id: <179642275274.2436782.18229090453737211346.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 16:19:12 -0600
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 16 Nov 2026 18:39:11 +0100, Marek Vasut wrote:

> Set the ops structure as static const. The structure is not accessible
> from outside of this driver and is not going to be modified at runtime.
> 
> 

Applied to u-boot/next, thanks!

[1/1] misc: Constify driver ops
      commit: edfa14a26073924b674ecf5cac6a7492b539db51
-- 
Tom


