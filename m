Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE07D606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IONYSS/k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YO7YdX5m
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 64BB5821CD;
	Wed, 16 Dec 2026 14:56:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NDzX-x4a6QjD; Wed, 16 Dec 2026 14:56:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8DA3C821E8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797432998;
	b=UGOt4N7oO7axAVPVGM7C7XYhK0uwFCOqCIBMQKW8mXq4I2+aX+CtnpQ6sNYNxBXZ/qgR
	 ArbOF8/XKRe9Z1XYzZyNoUSP4urAAINXaZNYTRbBXW1Uw3banVoIoWk3yb1ZKUnLFqjsh
	 6XCVohAKNwHj0tVCMJsTsuGweUtvZxzTFiLvjCNi+jwU7GuhIqirebwO/Eirel1/SEhUn
	 lU77kPgFvdPBnv0mhT7KS6VAp9ZLairLqe7a1TmN+1qv9idWVPS834qmg1Lye8ZeuurqX
	 DFDHrpDOfpw/iXwDsDGUK8lBIu0efUxIa7+IBp4M2juwdsQK4BLPo0F6hwbl8G889OQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432998;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0f61HDMI/GJ5JxSlJK3B1a3D/YdgljmBG7fCjfKqJXg=;
	b=mSZWBQ+sjzGriq/CT9GEUM/KevSyp6IHejBMNPkV/nlAjvREKIbb61sxAB1P295LCk46
	 qF8KsPgPNmb1y+qjlSGLFJCTsRv22c3X4Uy6u1i6MnQa6AWfUh3xkcVTL8K83LqZsg/8D
	 2FUzboQmFfVt+XVTSkaEy/CzlGWwi/z/fMOiI9Ly5r9+E2wgOsfMt2zAoTTraUH1qJ5ji
	 ffa2oHrLPfjLjupvVBRPsyPBRC1BzlsTY28JV/d8JZxD9EBPyAc/jVMy30TujF6YJYZtr
	 t2Q6Tu8yP/1/nbLE2VF6zngizj0DAq4gisJ9zrss2DX4bSvh+VH1a/tnsh/Ixii5Q7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797432998;
	bh=0f61HDMI/GJ5JxSlJK3B1a3D/YdgljmBG7fCjfKqJXg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IONYSS/k1vOIYnkTNPjpoCW6Eox5ipGjHja5i/SQLkvyjCjlrLiXHP9wAJObdenPY
	 m0ogpgyPaysO59AQTTdKHH4aNwmI0ar7wZ/9HH2CRwoDxvrcQQ09XSz66dTxxEOTgR
	 EVO284fGT1ke9XFZNvw/h3h2nAxfFKZWoCoLt+dU0yxg5lkALU51qFrRA69JG2SP0i
	 w68xx+xSbCINUO6x6DdDlBX+WTXLet0nszB/NPBI9fBt7IalbZET1NoHcSxKsWjDV/
	 Ug/fOB09EGUsehktLXyAGr5wEL4bdYIynXRSP9UK9493PzfmqOkIKvtU3ClFQsJs8Q
	 JY7HgW+mZXvEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DA3C821E8;
	Wed, 16 Dec 2026 14:56:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E4E3F1BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D6693405F3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ig9D7OcW-6N6 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:56:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3C308400CB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=YO7YdX5m
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3C308400CB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0A48B413CF;
 Wed, 16 Dec 2026 14:56:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714E01F01562;
 Wed, 16 Dec 2026 14:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432992;
 bh=0f61HDMI/GJ5JxSlJK3B1a3D/YdgljmBG7fCjfKqJXg=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=YO7YdX5mZTdSv9+zlI/EZMXWN9VKLtHDphSLKXbJ06zRa9Kuc2hQ+LmyNgyyz7xMO
 5Z+PkA3zLLlIcxHhEfLxcpyK45ZT9xMLKqcrKLaIDqSEKwqTaZ+BXKe8Go2DL94oZ/
 nO7EcA4mKhwLyMAcEP/UnErx0+nvRXUNLhHdEZqCvw1/zDJ1uF6HnrwJXi7HSas2ZT
 JuqZ8qr7MMeHY4/PoSCVpoLUakAXd9LCpytxhU5Vyss9GJtcnZ81yl4WSwYqff/KiQ
 2LLYN6/VjO3GScE8CCJVV3Qz2CjW+Jo9itFBn0w4pvxNEesbqZtKtxAVF7mINtsbBt
 hjXRGtECEr8Cg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 7/7] doc: fastboot: Document block device selection
 syntax
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, u-boot@lists.u-boot-project.org, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>, 
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Julien Masson <jmasson@baylibre.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Simon Glass <sjg@chromium.org>, Sam Day <me@samcday.com>, 
 Francois Berder <fberder@outlook.fr>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
In-Reply-To: <20261216-fb_gpt-v6-7-d13d53e8806b@oss.qualcomm.com>
References: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
 <20261216-fb_gpt-v6-7-d13d53e8806b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:56:11 +0100
Message-Id: <179743297180.2057328.3710335848681192046.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=555;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=++32H+s6dgoeFQnyz6CK7Q62/7GBGDJIqx5WRFY03wU=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrIqaS0wMvaRPnAtPiWts6dCQReyzzDVMSoREv1
 d9VgnHpCb2JATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCayKmkgAKCRAZDR20Zk4Z
 NQCLB/0UTyoTE6SErBcy/VuZ1JN2EgasXnoPUqlP6Wk2m3KnjGzNan5jGbM7wkjcIXs+PseNLUP
 V9koUYCvbr6B3JdE+ahHVLHkPmIyDauKMpbLh9eQBiO1ExXMH4+aBVEsvz7XFQroyXoFI4IQCuD
 35dSGNNJjtNMydwwfBoBYWWE3VG4NT8kdm5OUggw77WyeSw3cscjEwsHmtl/vCy8dtALyX4uYnD
 FW/ZrU3Zv9FoGih6XJFrrEig1DWrtQZBfJz+GhBvEEyZkeleokWUZTsfHjPLadMaIXHTmgHd8+P
 ugSpvP6dXbTWpPflfDL5i4fppMyxLv7uPUxPeD/rir1EshDt
X-Developer-Key: i=mkorpershoek@kernel.org; a=openpgp;
 fpr=8234A35B45C0D26B31C1A2DA570338B018144F28
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 17:47:54 +0530, Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com> wrote:
> Document how the block backend selects a device: a partition name is
> looked up on CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID first, then parsed
> as "<dev>#<partname>" or "<dev>:<partnum>". Add examples for flash and
> erase, and note that "<dev>#gpt" and "<dev>#mbr" select the device for
> partition table updates.
> 
> 
> [...]

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>
