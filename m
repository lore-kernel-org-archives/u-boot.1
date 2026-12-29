Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB12606A684
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 15:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e7VSX42o;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=quGeJgny
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C909960663;
	Tue, 29 Dec 2026 15:27:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IVAVC2k-Go5j; Tue, 29 Dec 2026 15:27:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2BF36606ED
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798558068;
	b=BIFyThBLYxMZs0mDN/plHhWxn9FjBnOOgE4kgTcknWfLARAPbPcOsIv0tK0ICc7MqyDp
	 5Mx3lduF+vxKqdohEGxdxk07g3i41xzvApNJKOpbHh29oOq4+TPGEDuVvX6tmYfhC1dqI
	 HVEvYQE8LVhDD8vvXeALBSmNmYfc4hNfp3EH43tfOae4Q6P03HrUFU4pKO70lm3cFsrDC
	 s8oG6qVh9RuJis7pwMupbnx7ReIsE8YRiiDdZTVGaNe0b5LQQF3JzHn06JFaweXBuz02g
	 3kCPwlYwgSuE15urUTi3ZsEbNrmzMXqSa/IX9I/VInLDgbDmOOxfNNHCoG+uAGdiN1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798558068;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NvcyN/chcv381QO8nUBf7ASt8O6d5K6wgcuuFacEtJs=;
	b=Z02osepAosGMX7ETtelTPYMViO3u39T6TIte91lQIYVm61oWaEgA7SMdrlHm7/6UiuKg
	 Nbz++Axm6zjZsRD9QWqFT05EX0zWeY9DaHF4/iOcqISQaqGzYeYuR6aYsHezP+mEUSbqA
	 Q5l0hl8UvH+f7SK4kowcnpy8G4sV+I4IimQfh2qWr4IGrT6hn25Bs8jvVrhyNJLI0bFoC
	 DvCyNrNAlikv1jZkpezlnOlu4+AUN3fxOOsSA/e4VyxusPwMP/jJTF9o2eJGS9Gp41yqC
	 aR0zAYCzRi1Ys6l3uMTUnxmBzz/2miznQ3pFxo1gmta+DA4McERtZlDMVkY1AB9fiXA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798558068;
	bh=NvcyN/chcv381QO8nUBf7ASt8O6d5K6wgcuuFacEtJs=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e7VSX42oyIZN1TOYbi7oyAKq1cmJSJo8DnPBUin9REE3AtOePbB3TbvtS9Cr68Ba0
	 7swhntFZHtAMOHJD/UPmCGH9ju7Boss8MVXWgaB2BCQJgPbKgQAAKXTq+elNlrOvTC
	 hsjZMhc/OmgUiIiFlu+vf4h08NtxtDxkGodi6ItvBHyzZoAX7DeSPFAucawdMdLdGF
	 67XbTS2bHmLbQW+cbNJS2gELluRUL+OsTr9MwvsBl9tZKexd1o3ppPmumUOmd7Ls8k
	 V/36TyIzs9qN2oFbPVRbZKwq7twrIIshKbv0B2h4QCFQyjK/IOXpc/P4CsvpZIBymC
	 0BAjgqygZ9gSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2BF36606ED;
	Tue, 29 Dec 2026 15:27:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C17849D5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B28EF40198
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jDqZBcqyk7wN for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 15:27:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1B7434015C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=quGeJgny
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1B7434015C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:41 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-73d0b393271so3580651eaf.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798558061; x=1799162861;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NvcyN/chcv381QO8nUBf7ASt8O6d5K6wgcuuFacEtJs=;
 b=quGeJgnyr2KdvraOg60kvMoJrmVdGZVBdMWhXd6i4mX8plo5oHOg1d51Sv2ACoWUhy
 DOrN16tpJ0utBZ7lhJ9YLjJbv0l1e9Ln1x3QXGWVmonE5LHHHDTIzzGS5WD/PQ11xYa0
 rOsfySp0U7+G05Qab83k+zWLbz4RwI74a7Z6E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798558061; x=1799162861;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NvcyN/chcv381QO8nUBf7ASt8O6d5K6wgcuuFacEtJs=;
 b=PMelMQWTT4F/3BRurJ5W/HoUt8ra7uA5q5fxFP+bwKX5oNG22Gemab0P3Rav0DCt3v
 8XOXIN2/SbzpfLF0RGmDneJQlkSdoHBQQrStdU5WAek22yl4tav97Q7QXiixI77Bcas4
 kqj7iP4XY8hGeeo8kpTCdhruRmQlWyA6OzBlo3VI8ZPf5tv2CyS3ByaiWbC7YHpE90As
 hAUvdtXG0qWcoiEMB/7uZ1HVNSB2nyd5W0hcTFVQAiEB8c/Rxq4mm2wClmPbP4ZX+xPY
 EiHP5bC+FU5R6+s9+IzwsNsNncQZI8B330dokAAaM6vg/KPIvc9KcRtg95DJ+/Tg6A0t
 wLaA==
X-Gm-Message-State: AB4q+uEUHnhPwfuJfrSKHs5OejuOpKYdMSpsyZiDjdWK0msMjsTQai5E
 o9W5GZpqwbzp2AJEM3+aExnMxrNC6uHByHwu/nBXANqqdTfqBTE448RIAIaXsQNyaar7NOYLciw
 h6115TuPk7w==
X-Gm-Gg: AZFdTZd8c/EAVl+oZydp2CyacGsVp9vGADrSY1623/d7lqVXmWcyX6jQZXLvQFhnNP9
 RjKpArKiaafOxb6YwJ0/cO+uH5nuvbbRz9OQk1JLX0Ns3I/+7FK4aeuHlb7ERwh3GmPHOfxFK8v
 /3sM5ZL5k+2DuPQpFlRAYYK4+3qHQv9zNbvlxAAFozPSw+iYPS60YCHxMTRxy4om9K/0QOZcfhH
 Wtk3OB202VWjP/6C5jOnYiQoNtIeYUj6uEcpToMuWmShJa9OdhHVAcX70ecEXguy0n4sYKim/nP
 OTyjPXfsfEDRhUnPUEzlwZP/4XoYVPx17h6APxmA4z9mr76fLTHTjxaqn86gEzsZ2CvJk9EkSAc
 W6I/MuOJyrjBLHy84nkFI/FPY/6EA7UhtI9R7F0p8xuJkacWVDBXvqE5fXn/+natnpxQjcHATmt
 YyPRkLGZkhDXYm73TLxOR0wPliB9J0cPP5p0Z69uGhmY89F64z7N9sFu5eAqcvDunEpymXraFBZ
 VlDOoMZ3vVCLUmlsHfQmfXmNDMOpMuqvpWY+4WCKwHXqcr83VBVOHpWwilz8xTffq0rV6UeIIAx
 ipC5/mduwe5waCrw2FUoe924ArvjFCF8JFwHXT3ZDnvClaXKtWD3qjoyiB6SI1JyrACBOW40Sg2
 8XRMoMhawHrLrRMQb96q0eMrTACvJkDjM9YX2EvXOvEMQkpyCM3R07sTSZYYNR5aos6iNFty6gl
 RYvdcxj4kI4WassC+hxv5T6Tbe53jqy0GAM7dxLgm/fdR25PpXbCA=
X-Received: by 2002:a4a:e681:0:b0:71a:fb0f:810c with SMTP id
 006d021491bc7-73ac71140a1mr13319247eaf.63.1798558061058; 
 Tue, 29 Dec 2026 07:27:41 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e6b8164fcsm23129774eaf.13.2026.12.29.07.27.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:27:40 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Behzat Erte <berte@netbsd.org>
In-Reply-To: <20261213-fs-wide-offsets-v1-1-fbdfb5fc5691@netbsd.org>
References: <20261213-fs-wide-offsets-v1-1-fbdfb5fc5691@netbsd.org>
Subject: Re: [PATCH] fs: Keep 64-bit file positions and sizes on 32-bit targets
Message-Id: <179855806055.3959964.5320025888622832735.b4-ty@konsulko.com>
Date: Tue, 29 Dec 2026 09:27:40 -0600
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

On Sun, 13 Dec 2026 22:23:16 +0100, Behzat Erte wrote:

> The load and save commands parse the file position as an unsigned
> long. On ARMv7, a write at 0x1002030fa0 ends up at 0x02030fa0.
> The size command also loses the high bits when setting filesize.
> 
> Use hextoull() for the position and format the full size before
> passing it to env_set(). Keep addresses and transfer lengths at
> their existing widths.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] fs: Keep 64-bit file positions and sizes on 32-bit targets
      commit: 1a1c8443b524c06252fd0e57ebaba1d2bf7b0054
-- 
Tom


