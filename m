Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A35606A6AF
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 01:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aqXGwe65;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=VStZzQ9j
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F4171606D0;
	Wed, 30 Dec 2026 01:10:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k3tyWW3J8a5p; Wed, 30 Dec 2026 01:10:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 50EB9606A6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798593018;
	b=IZ9OgBMcF6ei1t1dRuAPyUrlCygreYfeSUXCL/LKtTaCNlGRF6/NkUWbeu2e5YlnG38k
	 uey2gCHL3NOWIyCSgBICnipqhgcl1/GrSfAUM8CdpRu09DnreyVIleDzcVotOr3tHqqpe
	 oj2eZfpwENkDKbR7jvaTUcmeyZ8Grbhbda3Okn0MfAjnh9fmUhI5XLbx3vckCyPGd6sSh
	 ndZWRIXDsbKJcJFgcE/nJ1+7zAWhZbUZPOEeexvxZ2+4YC6CatSlSXdp1rwLtQDTHFJd5
	 eAEUlJIi7MFEOOvx5/SdIc0QcWgoP0HVB+hzWyWbje7Xs6zc7gx1/9hjBZ6Kf6J/HQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798593018;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jNs5/Lr7TZxtlKLdFOKFLtqdRMwFTzTRbgIdKn8bFw8=;
	b=PkSYv9ErBELIkKEhPv+oIUB4hyvlpl7LIqD0crMtscfsevZ2fqwx6o9RLqDenr3wA2u5
	 jOlt7SAoR0T7PBriIbc1uiKchQvJlLXfs6IfI6uOhd4qf7yjaJvCX8IJ4GB80PfyAPd3d
	 ZqXrPskSkyT1x5JUmvXpUEnJoCxiqZINMsyqKG4In8z82o/kjUI5tmQDcYfMnm9adJzxc
	 Bl1n8fugnhOGzj2rn1YAodkoppjwIrqLY9SoaVEeghZccBAzrp9pdUurp1qTOHS9G1qix
	 tjhGJCwvRlUcapy6sjQs3DYVK9CZQsJbkgnNaxbp3rfW1qI7GGZZyCufklzi9OA7Mfg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=VStZzQ9j;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798593018;
	bh=jNs5/Lr7TZxtlKLdFOKFLtqdRMwFTzTRbgIdKn8bFw8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aqXGwe6590fYNm1g2qnmOJnu8/DsYh2zSP+Iw4BfCDzuBaKFzH8NDTWqYUOrrnKdO
	 2KpSs0ghghGaOSHZlIlHvOIeUNEWg6DLLPEub2WGDHCyCzy6KfwnUOOoNVtv0/dE2/
	 45rm8lcOrUA7jYPul+PGGDMMhGEev96VrTed/t3SsBIN39W8OhJj2BdYQj0qMkFDSX
	 uFHu1AjGEJhV63sReJXukDcWX7lRdivVjIPYItHm3OMPU5s0+jj+TNPfgPfcW8K7CN
	 YcjKQbp+tc2dnkqQd5bnQtNeakQXx7zXYId5tqAksqv5/7XdSO1LKqjawirvkvlROA
	 Xo7LxKEW+VLFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 50EB9606A6;
	Wed, 30 Dec 2026 01:10:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6AFF2760
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4DEB260680
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jSmqnsY9N8zU for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 01:10:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9511D60681
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=VStZzQ9j
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9511D60681
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:06 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-721a72788bcso2181855eaf.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798593005; x=1799197805;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jNs5/Lr7TZxtlKLdFOKFLtqdRMwFTzTRbgIdKn8bFw8=;
 b=VStZzQ9j3EPVRlRCn6uVE5/33qDHnpDhA3iYJYXDJFKWRWyTAybQOZVhtE6rZvexoY
 A7s4oCjXoXdYWYrjLtrdFh4pOMNnSZh+6uuq94pf0/DT9KVdJ7zvWam3quz7iVtJhyIu
 xfPubpvaPy9B3gfGixApxGuiBUKNmHxH9UV58=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798593005; x=1799197805;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jNs5/Lr7TZxtlKLdFOKFLtqdRMwFTzTRbgIdKn8bFw8=;
 b=Zv2HFsiSN47TwsWOyU2iOXcD3Arsy2QZtHn9sM+Q77CPPXevilXR3J/ttTvfgqOhyU
 RYWyyR66rTZWIyheuEtt8icqmW6SvhTLyT3yApl2/jVlzURMXPlKzz8tB6KA9zTQgG5m
 VtkJkUBd1D8sWIvQuoc/JmH+apNHh113biNGGIIk/Wurs9E2Yo3Jp5vM7g9XPS5UBK4q
 3rB8muiIRm/KxAhwDc0hXY9Lu9CZ/DPqDZxpcVo51gISMizYYVWWQWtSvl+0GStW/zL0
 19Azoe26S3xW4cqifECzuUP8yv8YyX0Cc9PPR0FdZivyilUtT0wHgRXZe/1L53XqIs0o
 IJRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE9Bg1AwDZntYz7JkEEiQv4gX4R5JTNvDFAdDlLqfYkCjxuwqY7/jtzj7QPaa9h8YL5V5JDxjw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGXYL4IGdWyVvF63YdfdbhXOBc8ChvVvj/QlJacB1EnCuB2V3RY
 H2VJxeXCS/Q3z58AKRqnolkvmhRoxaibqK1ufje9U1oO0QYkkDa1WYt/y4reeU+vJDE=
X-Gm-Gg: AZFdTZcR5heZXDrwcjne6VvSxLjK5OiZ2ITqUDiafKb5QCT57KzppB5IWd7YIBBnund
 RFS6lLn5sWO8XBDSKavj+DCQ2U3nS8g7RfjnDN/mqWbIs/yPa++2b7kiPEA5+AYcdm/N9W/pVuU
 s7dzy3nhiMPJePq/zYhgpV0NeC9fwBWlv5JNbcKntWntnkVSka2PkwVAy50472jMnH9bLsdHH6G
 zQFTfQaoc2bUuI90xQbTL5GLLHXCTq6+aA/2pA/HRSXFDpE8JEbF5/4VeTDzZyWBToZjWAxGgoI
 ymro8nuysfTa/6ffTPZauzaCTkaIgcajdZIOUNdKMQYA3ZMp5D0fwI3IWlC4jOmZTJT73O8TDhF
 zHDKH+wRguKqjUcEd+lcwFt9qjxVzgFpdpVIxP7Ng/uccuQUPyqUvTdqcQ36cVv5n6qxoOs64d1
 GZHoJeXu/czG7Bczzg2P09uHIq20d7ag1I63ZUmCC46cpWakKJy6xmjn5EvNr6JmxjRCmO25apB
 KIQCK/KA2MGxFbp0T1+WoZRZ8YJovjV8KsvWh17oxZAUPPMrWUQG9XUyg7uLzQivWy63eQ3yjV9
 0AU6zJmnwKqxdO+acCFA2/cqRUIZq1bVvP5JMGQdLutnK0I4Mh3gLPGaGzbKo2AJulXdt5F4wwH
 4fbErixQ8Yxh8Rk60MfOuLwh+2Oml6CD6R6OEUX4GKzj3zIF8cFy85NyqojJq55iBBuJxQBBEor
 FS/PVMmGuO0EbZ2wGgrVLej0IV9KwDoAmvMREIxKL4h24UlXBdP68=
X-Received: by 2002:a05:6820:2214:b0:746:95f7:4cb9 with SMTP id
 006d021491bc7-74695f74e0fmr12447355eaf.11.1798593005275; 
 Tue, 29 Dec 2026 17:10:05 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e6735cd73sm25524839eaf.5.2026.12.29.17.10.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 17:10:04 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Etienne Carriere <etienne.carriere@st.com>, 
 u-boot@lists.u-boot-project.org, 
 Antonin Godard via OP-TEE <op-tee@lists.trustedfirmware.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Bryan Brattlof <bb@ti.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Joakim Bech <joakim.bech@gmail.com>, Jens Wiklander <jenswi@kernel.org>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Markus Schneider-Pargmann <msp@baylibre.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
In-Reply-To: <20261217-bootmode-am62p-v1-0-8e128857f49f@bootlin.com>
References: <20261217-bootmode-am62p-v1-0-8e128857f49f@bootlin.com>
Subject: Re: [PATCH 0/2] arm: mach-k3: am62px: support reading bootmode for
 non SPL
Message-Id: <179859300382.4103156.17424232308196483239.b4-ty@konsulko.com>
Date: Tue, 29 Dec 2026 19:10:03 -0600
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

On Thu, 17 Dec 2026 10:48:12 +0100, Antonin Godard via OP-TEE wrote:

> This series replicates what is done for the AM62 and AM62A SoCs to copy
> the bootindex to OCRAM (patch 1/2) and provide a way for non SPL builds
> to obtain the boot mode information (patch 2/2). For example, this is
> useful for U-Boot on A53 to know where to store the environment
> depending on its current boot mode (eMMC/SD/...).
> 
> 
> [...]

Applied to u-boot/next, thanks!

[1/2] arm: mach-k3: am62px: copy bootindex to OCRAM for main domain SPL
      commit: 77b8d3bf304a5dea0e5a9cf29380f20ec6b50c2b
[2/2] arm: mach-k3: am62px: provide a way to obtain boot device for non SPLs
      commit: 5647ff28d007bd3a61fb63c63a6a4f3b933bede9
-- 
Tom


