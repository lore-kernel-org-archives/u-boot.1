Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D40D606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ycFoZX7R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBnCK6NJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 579738224C;
	Wed, 16 Dec 2026 14:56:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i9iXgF9VRNhf; Wed, 16 Dec 2026 14:56:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 61CF182243
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797432989;
	b=ReQYa+RU2bnyBcvDT2VLE8tbZgXWOm4GXa4hG4gSlCGYAIL1CmPk3F1l8oDDfQ9C63vo
	 rDB91UwuKvbXR+TsT1eCVKQrYFVgaFXZ5Wkt0VobYKJCkeBb1zIfcgxW45Y5C6BEuYGXt
	 +sV81PYxU3D9w8erwhOrZGQTOv/kCRl4XZxc0WSfmW/7HMGv9HUjl61012lZ2JM80eSnh
	 ADUjK88ZNq+JxE3Bi/qkt4qsvIKaIvh+oM9/QveIkz5yR91TZ/XaTTgxVzXHcruYUZPfU
	 QkUYuYLUeOLK0htdqeGkw5FfnRbN+ogWAFiy2vXWMqjmzv2NK06FMJxjYScKK/0jBtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432989;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=E0wNzx0AXZRFWnULWps893nDJvXXkjXoUdVdZMc4Ioc=;
	b=Nnbx1G+HvRFQRwGRiYlgZ9pXdGpFNJg1ztGnIk8KI6pwestMjX767PeYaZOefPQW+4z2
	 VOLW3tJ2ZwG6F5awjeYydPYHeEwEQrqX4h6c5HAR+puKhLMWmOGWxlczhv3u3hkin6TIL
	 ThV1D3yFxpHrGcqHwJiVJJ8Axkt7KrJkeaW48gVqq3AQGrLQ0+AGhzj9D33ajQzPEDi0N
	 0THOTpkJDjQkdfciba7Hqe/ZB9CkJe/VEcmoAHjugA6Q6PvyVSCW0luMWLwi5rzyw8RMJ
	 1Wic6/apBJoQOmicmWVHiKgo+udp4soUfrxdTS9+lui6gfax13DjmKzLTuw5wEKyHBw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797432989;
	bh=E0wNzx0AXZRFWnULWps893nDJvXXkjXoUdVdZMc4Ioc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ycFoZX7Rxzn4kFItqsZWfJAO64OEEKYaRK71fdqVZCPCz7RiQh37gXiOdAS+ZaD+L
	 MyN2ulNBToWNmAwLI0G2QcxVFMsk2CaO6RzpaemHro9GKnooU4wG1tpdwhMlShYP/6
	 0L6whfA4Q7AJSXFR3iuxeM1qB9/cpxGnqVl/6BtcyBmj1pGCGLtv1wZOPdonTeiZvA
	 ob8exxMD4H5MkXemavyjZd7xO6XUknPAX+ly4gRvmciF7HD/UrN4i1uH+DaJ0OIjYD
	 erktuZHvLEINSanlLlqbcHkNL0jhhfKLE5CNpcaGtoSEQH1uGKiYKC9y5AXE8YXoJE
	 W9UiVeSTglXDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 61CF182243;
	Wed, 16 Dec 2026 14:56:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CA3721BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B020540F02
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8duIMVl24XnT for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:56:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1F26240F0C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=iBnCK6NJ
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1F26240F0C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 36E4B40BEC;
 Wed, 16 Dec 2026 14:56:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12DA1F01562;
 Wed, 16 Dec 2026 14:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432986;
 bh=E0wNzx0AXZRFWnULWps893nDJvXXkjXoUdVdZMc4Ioc=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=iBnCK6NJMpMp+OIgZCkQoc/M/vZxx1jWfD3aZcfBKrfAKvKdgsfHRddCF5OV+8+al
 guFBL6Zhfha8SS19hquvCRPFl0/FfQhXMI31VAmoPcQ/yEsjIsNQ1GRzYMIs5MXms5
 nJqzMC7MfZ4tW8jW60ZPMnROn2hDRuheOxxspyyw7v5HKqFywNmz8rYw7mqZLSz6Xw
 w9fPyldSgAhR4bpBYKelF3ZOBR13neLu9vfRrYH8GkN42E0Upx94xGJWmGB87l9IGl
 PhBKccemJlVmtL7qIYuuYQFyOmNA04JhqA5WLxrgaFX98yTv8qgzJ6rhFd3ZIhbGYb
 TtYe5gdIfxvHQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 4/7] fastboot: block: Share the GPT and MBR flashing
 code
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
In-Reply-To: <20261216-fb_gpt-v6-4-d13d53e8806b@oss.qualcomm.com>
References: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
 <20261216-fb_gpt-v6-4-d13d53e8806b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:56:11 +0100
Message-Id: <179743297178.2057328.14870577731863320555.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1697;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=gTiuY7+HLRL3WFP0eAC41E7qcdj5qJvGWgF1RWrdX7w=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrIqaSeXorCGGtNVqf6dnbjvfLOeHLbEc5F3IIg
 kHKTxq3AJyJATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCayKmkgAKCRAZDR20Zk4Z
 NZi4CAC4cqlZlf/23Vxc4dAoaPeZPq1szYOiIX+p7agfaBKrB+4V8N2qfUTpj5H8K5HP2F7XR4S
 8ZQ4AqsVJBeQKxN0pp42kM46qKPDuv3VUH1yfQNtRN7DGWoyZ1hsiJlCtKeJhKrjHRt2eQDOxzA
 INJJGHdXtMrn4bo7y9m4V2NODqaSMtM73zeYJmlRYt1nQRWdrUx8kTSQTlkeE4pk8C2Xm/Vysdt
 k7HvBgJgqoo7o3JNzfkGmOM402eOy2G7Bb5re0H1UZAXz0Re1Z4n8vjS7/5r2FqL/8N60VERQgh
 W/ic4UtGn/xlaXyi58rxS2xlgr1smHZbG5iXZGTqrk9qYCUX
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
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Balaji,

Thank you for the patch.

> fastboot_block_flash_gpt() and fastboot_block_flash_mbr() only differ
> in how the image is checked and written. Move the rest into
> fb_block_flash_part_table() and pass it the validate and write
> functions.
> 
> The messages are built from the table type, which changes some of
> them:
> - "updating MBR, Primary and Backup GPT(s)" and "updating MBR" become
>   "updating GPT on device <n>" and "updating MBR on device <n>". The
>   device number matters once the block backend can select the device.
> - The response for a failed write becomes "writing GPT failed" or
>   "writing MBR failed" instead of "writing GPT partitions failed" or
>   "writing MBR partition failed". The console message changes the same
>   way.
> 
> The "invalid GPT partition" and "invalid MBR partition" responses are
> unchanged.
> 
> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

I'm not particularly keen on having this refactor because it does not
seem to make the code more maintainable/readable in my opinion.

I understand that code duplication might look bad but it's always a
trade-off.

And in my opinion, we don't gain much by removing some of the duplicated
logic here. In fact, we add even more code (46 additions vs 26
deletions).
And even if the fastboot messages are not guaranteed to stay compatible,
some userspace tools might rely on which messages we receive.

Therefore, I'd prefer to not take this patch.
Can we consider dropping it for the next revision?

Thanks
Mattijs

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>
