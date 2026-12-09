Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15241606A33E
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Onasyeca;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Hi/TuKxF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E629740BE5;
	Wed,  9 Dec 2026 20:52:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2O1I1901_LO3; Wed,  9 Dec 2026 20:52:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3720440C34
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796849570;
	b=s7dNNePRjOrCazJzr3cGm8Iml2J/dmSuvzZj24jZpVAIk7A57JSsGwjl4K4TE9U8jzIS
	 cISHepjTgBOJYwvYwFkXhXeXpvSuvx/WN7p/xO37ZC2KMnGKrH75Gs/wVDnHg2t1IVJ6k
	 b52JaAj3/IIw88h3xKxOS1YKWu5XDGe5INGpxtym0BC/LD67PPmt6Bpdd34iskDVv8w40
	 rSC8+NXBBxe2lEEFkBesiptPh67yTJlkWtoybhenlbkCtdVMZfezTj4vrpc0acFcvKnrc
	 DsggSlJIlY44Gvj++2gOvKCoNqoC9NkT0znHVXjOYM/8WQPgaKQ1G0KalkbtqrEkUSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796849570;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=tov0BTYoTBV45WHixk1E7c/TF568uSug/69jYM7fY3A=;
	b=qGuZ4XUvq/Wd/QfSlIQHWS8fjNc7Fcnlnb58aa5dFziBW4D5nQUE4ilIy6olCRlqovnm
	 AqC3fsbH9nsPFh8lI7VklnYHODie3snWjtYGocmFYGNg3EpUwNZPI2p84iYb68hhjmoYJ
	 59IW1mwMLkfU0dhNEbwVaclzBLM5I3b2T2QWhmn8ctfU9efyahTZmtqkGmJ/4kokj9Xl0
	 t2lkDPplT7KbekzTa4KLSgvIuuaihzQs7kNj8aQMqV/v2haYDkPsrwparNnl8WCyr5sZY
	 EQpg6oWI+KRNG5mNBB4UjoBlZnNalp84ccJvY5hNiJ+TtWSSkC4xAAw6/1DHuFXmIDA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796849570;
	bh=tov0BTYoTBV45WHixk1E7c/TF568uSug/69jYM7fY3A=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Onasyeca8uL+f6n8sKQI+jOD3Dw5tFTdk0Pr46imFdawu4Wy5jhn8yO8zrF2oPG5R
	 M3bxSorO5uRyrK3Wz1v24vl+fkOBc6TVeNwCShQUqFmgpYi2Crq0nQ350MVzHyxlx4
	 VcwJpFZ/5NBIbVKkhe9sLhQH/a2oGGdVcglPHc52uHEIea83/ldCt/kZcMVAvRvt1h
	 7Ny2b8Ka7mqJZNXf478zrzzkmcHAoxnHpVCa0H4Blsw2UPytyIBG5C7KXNpNUGEdOQ
	 ifKXj7t7Rw3iLO/+Vij0CE6TUCKUBlCjYm8dRzme1frzCZeeBrSftarWfQCcJaIHHm
	 3dmau8urO7PZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3720440C34;
	Wed,  9 Dec 2026 20:52:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DB5B92FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:52:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C183660C19
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:52:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ugUEI8eudrPY for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:52:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 10BA7605DB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=Hi/TuKxF
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 10BA7605DB
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:52:46 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-71ab5e64742so796190eaf.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796849566; x=1797454366;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tov0BTYoTBV45WHixk1E7c/TF568uSug/69jYM7fY3A=;
 b=Hi/TuKxF0qmo4BR5T68BJgRtfuMWq4EfIPXXNI5mwmScEIH7NSsssK/d6qbhKpjGzZ
 xU42P3PEIQF1fccFJy9v/txevfVcDPIlvxfp1t1cZLaqTbbWtM+LyUx4OwrVFcHxnh55
 HkEWmstvGQ5XoNZwpwKylkZ1VTiNup45z86bU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849566; x=1797454366;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tov0BTYoTBV45WHixk1E7c/TF568uSug/69jYM7fY3A=;
 b=hCEFN5YIt4KegpNwlToi36CWF7Uel97lnyH9wvk+ePXB9BA6AoNSh1wLjlxbHG4hxC
 CSfXkAuCNk+8cz2zKqHz+4JhqLuiM719rloP7p3ro37wkHY3cg1WH77imZvN9WSifB4z
 08T44H5bXei27XikYnBYbVQ6osQeW3XoFyNZRkeFenzsgJCSc80dW8G3A8N8li9S6j+e
 JqGhMN5mTCPPmm8jPWHRENAUQQQs6pxTelnC2j14gzJHWGzLXf6fUolOoKl3TVfJJ/sI
 sFvXC1kP9abx+QnRLyG0NSxaYJFwhIymiUTWhhk1j9HNxAYWe10Q3Tp7+y8E9k8Hd9z5
 GhiA==
X-Forwarded-Encrypted: i=1;
 AL+hErE6sPJDLf/3DMA2DcHReRWDdxL5ZP7biR7tCKBZBJJWXp6jiETixMVuywn7Qve9qug+GjcEs9A=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8t63O+yGVMv5hVScPSbvtv56QoW7XHTUVsTslhnBdC1jFB1h4I
 HWPbftlCfjAt+DLXQwQyWHc6FkswBSKMYmpy+bqkEw7KPTDnHIuxsf6Hen84ne01FDw=
X-Gm-Gg: AZFdTZcDnpnB2oLmDJQrqSWOMC1GdzeqLJ0JTdjQb9BtRryjYaSczlzLKTjxBOity4G
 ayAll2TgnwXJramYJx4Igd9rHnRkU5imQDQK5Jile5TigLDAhlqbncCoU0raqBv4xgq7zRjrkCD
 xlc3J/Dkpdop7x9cWVaOU6WuIt8OFDhhp5rL83G93LyNYcT5F8586aH0ZqiqV/VyAA+bvauahP2
 qe6WCSpwfmnJPg0MahXMwC03XeeUz0EE9ckdDMyiVuMvsenLVuEJHokl3gmURfQrjcunnl/LCW3
 Np6Gk25f4mN/jbP7mpLnCOyZH0IUlwLEgjcoVnEURKGXJlOo5x1EvkwIjzYpQlRrCFZsx3bREU0
 rx9+004tyiuZEt2lW8MBN5cD2I5R7NxSm7qYoonLr/YS4BSFoY3qbEQoOJoMp3MnHYfBMCbDcJW
 dt56sInCwM2LdXufX5jZhG7MNzdw9MrEGhFJAGgev05eJ9yzOpvrIQHOqPuI+PENq9DArz15YFU
 tqn+tmCN54+8TePklzpocykqp5QEAzKExx/hoiHMqjAHdX5ZtdeYSBHiIOWnPsQK7t3msEdLeP/
 x7+FduRwpD0JSMJAJ/RhEBA+G7+niHlOJ6F7lpABerdNln4N0fCDgURmil0Cm//QnOerdt97t1X
 BMUJvcaGzn3mzcqIv4eabOzDpUUoa6M26zonXeZ+fFalneSWio1tgIGRghYovnQQT6tx9BXZdUC
 gDo8JaXgmdjRHd4tqOAOAJZrIc/zbFcA==
X-Received: by 2002:a05:6820:2219:b0:71a:fdba:b5c with SMTP id
 006d021491bc7-71c29bfeae1mr3328037eaf.53.1796849565820; 
 Wed, 09 Dec 2026 12:52:45 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4c1f0e648sm2778217fac.16.2026.12.09.12.52.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:52:45 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Tien Fong Chee <tien.fong.chee@altera.com>
Cc: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>, 
 Boon Khai Ng <boon.khai.ng@altera.com>, 
 Chen Huei Lok <chen.huei.lok@altera.com>, 
 Mahmoud Komaiha <mkomaiha@umich.edu>, 
 Kok Kiang Hea <kok.kiang.hea@altera.com>, u-boot@lists.u-boot-project.org
In-Reply-To: <CHBPR03MB9595353948CC41A4239754172EA7552@CHBPR03MB959535.namprd03.prod.outlook.com>
References: <CHBPR03MB9595353948CC41A4239754172EA7552@CHBPR03MB959535.namprd03.prod.outlook.com>
Subject: Re: Pull request: SoCFPGA changes for u-boot-socfpga-next-20261208
Message-Id: <179684956487.2708081.6917832824232689585.b4-ty@konsulko.com>
Date: Wed, 09 Dec 2026 14:52:44 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 07:01:11 +0000, Tien Fong Chee wrote:

> Please pull the following SoCFPGA updates for next.
> This pull request contains DDR retention and recovery improvements for N5X,
> new Agilex3 and Agilex5 board support, storage and device-tree updates, and
> SoCFPGA maintenance fixes.
> N5X DDR retention and recovery
> * Replay the PIE handoff when restoring DDR retention state.
> * Reconfigure DDR when the memory-clock handoff changes.
> * Add DDR4 self-refresh support and retention calibration backup nodes.
> * Re-initialize DDR after watchdog recovery, initialization hangs, and
> double-bit ECC detection.
> * Add DDR initialization progress tracking and required retention configs.
> * Improve controller validation, reset-status handling, diagnostics, and
> mailbox readiness.
> Agilex and board support
> * Add Agilex3 SoCFPGA support.
> * Add Agilex5 MDK external GPIO expander support.
> * Add Terasic DE-25 Nano board support.
> * Enforce MMC FIFO mode for high-memory access.
> * Skip the HPS SMMU secure configuration when the device-tree node is absent.
> * Update Agilex7M SPL data save and restore implementation.
> Boot, storage, and device tree
> * Add QSPI raw-offset loading support to fs_loader.
> * Enable the N5X QSPI mailbox before DDR initialization.
> * Add NAND SPL configuration support and allow the required NAND block size.
> * Add Cyclone 5 QSPI support and distro-boot environment variables.
> * Add the legacy peripheral-reset compatibility Kconfig.
> Clock and cleanup
> * Correct N5X EMAC clock-source selection and document PLL bypass behavior.
> * Update system-manager device-tree register masks and security-control
> register size.
> * Disable the Stratix10 mkeficapsule tool build where it is not applicable.
> * Fix the dead MMC boot-sector guard and related SoCFPGA cleanup.
> 
> [...]

Merged into u-boot/next-for-ty, thanks!

-- 
Tom


