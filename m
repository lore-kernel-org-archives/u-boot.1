Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8CB606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=agmB2bu7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOk3C9Gn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF51E82206;
	Wed, 16 Dec 2026 14:56:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FHwu5qwvhr1a; Wed, 16 Dec 2026 14:56:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B17B482220
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797432987;
	b=QidyM5UlfHCNHZIgoodeQXOP9EHP5mdDbmUNlkEGHTIPkMZ5zjicAaMtr6HB6oW+mUNM
	 lxc+AvZjF0vTB0lakXxbjr1v5CmkS1L/Jevw2DOX7CIgYLT4i9CbW4moEwnA2tOgcI0uL
	 7aNqbuHS7VMx2EfD3K/QP/BbZvtwHSLAh/cRlpZKn1Dm/7aQM7bvDqvX3kMkU3SKbFwDM
	 vekiVg7oaLrLuXR1hdDECce4kNq25pVMOknkiHqEewzM/WG+SleSUR1jSJoykL0NJmLlI
	 lMLYVIwv1+xTAaCSBlRjoBrl4Jo3RMDxRQczcFUj76jn8OE10jCqPppLVLDuY6R0n/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432987;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2naLjKEEF5tky4HP+BvJXdnDMzG/OJ7XTd8w8D6Z95k=;
	b=RPxXnhrB/cDP1d9bTMbnieY1nUI42mRdXcQQV1ZkQiATawnf6BnzHcLQDEHoQQVBNFQw
	 H/kKQeDiDo5hgedHRmNqW4m7VR1iSsLHAjQZ+jkMvI7Rzm5a4GiHkZD7GU6/sRuXpcwpt
	 bTw3sQlLPlqwc3zUakd7EWszMdOWOefuYRU62YHtxH1A6wM7gHoKN60rN+oNxNmIqD/dy
	 eOek4khKRv/5gbQAlg5WGKPe+6qmonfXRcTs+N17neFqNwnx0XWDDVP82qqEEGpV1l9Dd
	 QYg3xmqcsBB43pJos8IOMsNWmqV+ioc81fczNJ0Mymne0fM7IPcAIDUmZDAah0pnQ5w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797432987;
	bh=2naLjKEEF5tky4HP+BvJXdnDMzG/OJ7XTd8w8D6Z95k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=agmB2bu7SA/TS98nXJ+rxFqavVWvCU+q36+vyqYxmhHqF7B+8d58FPs0FwNUGWhsv
	 fpt5DPthsg6CKgBuZWfOsvJzPRfO+tjk86rCUmofzFOT/GGW9d8b4ORQJfK9lR0lJS
	 EzwN0v7ARpJAfOHFJwzmjAWfvBdUsSc1rrNcO0wmSutiyH4P5Qo7zlPGnKJFhS2gS9
	 FxWXNeC4Hv/JNz/c7tEXkG8PgeAN24/Y79HKIeg0UMIYpeIfq2QEhMhEu8iWWQmKs7
	 IHcYHZqbsVWbZkX9jTVjIIU9hqO4T3XaLJS7LZq0eVTj9/ChyJ9bKuDjHEIjgG+IvQ
	 MCZcFsbVkthyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B17B482220;
	Wed, 16 Dec 2026 14:56:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A716A2FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8D9EC40F1C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hCZYloGMRM80 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:56:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DA05840F02
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=SOk3C9Gn
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DA05840F02
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ECCC943901;
 Wed, 16 Dec 2026 14:56:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 622F31F01565;
 Wed, 16 Dec 2026 14:56:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432983;
 bh=2naLjKEEF5tky4HP+BvJXdnDMzG/OJ7XTd8w8D6Z95k=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=SOk3C9GnxdKDTNW2FNTy3D/NR+M3Am48HljU/w8gHWXRmjzymCgIUV/gDupX7obK0
 ggLL1lVERreQGwvs2nW+4bRPmb54Zk9pFsRW65GwCEy6utjmM0yOpzc8xEyfFPS2xU
 KcezQPSRdbl9M1eyIeKSIBHxOFn7ZiBi0u7CFVSG4RH+VMqtF+w6Kh7qAbdn0rjlCz
 eOsv+K1UakbIsMnQ4ktQcS2B0Zf7wuTUzWsJIC+zPbGgYTRun0tpjqRuav497wpFW/
 ijtsHVVwBR8HvBaPCqtsuO3Xz/osdNmJ+2egpjIc/cYxJi78MQ0Db++VeSf896Nw36
 qZqFysVuWPqzw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 3/7] fastboot: Add GPT/MBR partition table flashing
 helper functions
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
In-Reply-To: <20261216-fb_gpt-v6-3-d13d53e8806b@oss.qualcomm.com>
References: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
 <20261216-fb_gpt-v6-3-d13d53e8806b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:56:11 +0100
Message-Id: <179743297178.2057328.4206363312883151868.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=699;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=f7jw05+9CcETKjfscwLOZDWvPdOAM6Dm6Izen2l0Zqs=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrIqaSLA4qgbqE3N6br8X4C4/0vZeXK4ZR/KOhb
 zALomXJcjCJATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCayKmkgAKCRAZDR20Zk4Z
 NQp+CACKWqfgBSQ5voIHmf68PJJROWs4VqHQ10m/5CYo/JFQ8JUoMc7LzdGS3hppVyN8OxbE9+N
 eJiSNreQ7ZMrXugR6rp2L1Ytl4LUnECc+P3Vpok+U/+IOtbyvDsgU2BplffpRLLwtRkyPULuWrN
 6MV0ekXQbA+2nyG96Yibmtkm/JR5Abl3dNFrjgflUH3x2TBimLL6zvDj4pCzbKzDHJS9lytLuOG
 NONHV/CNdnE3lmUcGLqkl+49DdVQINgvSSi98PJgga29sRkKJDBHgAFhX/+QnAaph+gxvhJz2Zt
 PdszGTzV2WhKP9KOaVIOOrs3pWlMQsPIM+03ygVwF1wUqPQH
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

On Wed, 16 Dec 2026 17:47:50 +0530, Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com> wrote:
> Move the GPT and MBR flashing code out of fastboot_mmc_flash_write()
> into fastboot_block_flash_gpt() and fastboot_block_flash_mbr() in
> fb_block.c, so that the block backend can use it too. fb_block.c is
> already built for both the MMC and block backends.
> 
> The helpers take a block descriptor, and fb_mmc.c still gets it from
> fastboot_mmc_get_dev(). The code is moved as is, so the messages only
> differ in the function name printed with __func__.
> 
> [...]

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>
