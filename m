Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD02D606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ICzw/Xtv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9MTAAx8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1D5BB81F1C;
	Wed, 16 Dec 2026 14:56:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9baJ3qq-ehyj; Wed, 16 Dec 2026 14:56:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B5F3880C71
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797432996;
	b=EDZSXxuwXWPi5hBEMJJhzSIQui+CuttA/fqU5PkRXT886EiVgDd8ZQr/RsJt8hgFPDyg
	 gbdURXRhp91kmB9GsnvhMZk/0kdjqyAzye+k8cuIwNHCvWqi76mYmdXYsTq4KUErvsPPC
	 B/Tvl1W80uy/po3pTMfk2RKxO3zKyz+D8w4FMXJQyYaUKG3+KhqZ95YTfC2U0jbN1xXP1
	 S1fp0zKbiuhT7Osqx6m+zVUga1KJIK80gx1WyhXSFshV/+PwEnIRzzbKmH4rWaOy7M3wx
	 g8+hG68klKT+AYHJ/9XhFn8wnzkJ2C4dbzsuKL2V1tKHgvWNjzZAS49ljU8mYs/1fUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Vgt6gf5CrBxnHtIHC9Wz45CDM+qNd9wiqmAz5XtSQ8M=;
	b=Hw8Jh87Ccsza/nfymlTj2E6zf+KNtdhuOez4od4KoSW6SLXKznhJKfkAEZQO2G80KH8q
	 a/Rx3QdLv+ErHhIEhhL1upKIx2xstjSQDZpEFwCKX95OQ7TucEz71YWbB5gegO7U/iyRO
	 Y7yKDCewFS+K0mQb3i4zlC+YFMM/KBg0+oQZuBxDBmBrXwEe4isxfSwkc2ScqvFpNKqGM
	 5VLtockwgVP8MnD851CbY63oxHw1khDI5EsrpziDi/pg57gfEZFu/d2Wb+kh9ChAlaP4k
	 zVl4OxXnoAFu3ZaJ6aevJ7Xw4vNny4QLyqRrbhpeKF4slfCrv9KQnXU5nUGLI0UtQRg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797432996;
	bh=Vgt6gf5CrBxnHtIHC9Wz45CDM+qNd9wiqmAz5XtSQ8M=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ICzw/XtvAm64Joix8jUrRm1+MuTJn/UA/GzPMsEUKzNeDz0VI9RwGHS6xDD6ItVY+
	 Jte8TEp+zDTH2dGKAajdxnwKwU1CEbqJEWmVjSS8+DixSd/9cZ/Szr0zob4Ob1z36R
	 co0e1XLV0ezoF+z7biUXikN69DV66tqyW6BSdY77CdpQaP7owAh4vQAyua/fqgXSD1
	 Kmc3ByZpn/j7+meostfiCbROLa6tIY4GZEVS9z+QzjG/kjr3ATOq6UIwt485uYjUob
	 ZgTPZTmnlcYEQA+jtev+jmX2Ql4Pf1hF4+zOC6vI3aIIBeojZxjCaEfERZf70jhDBN
	 wJjDPhOviyV6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B5F3880C71;
	Wed, 16 Dec 2026 14:56:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 25DA61BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 234C7405F3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8robqpingvzd for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:56:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7519F400CB
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=U9MTAAx8
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7519F400CB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E86F361423;
 Wed, 16 Dec 2026 14:56:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BD0F1F00936;
 Wed, 16 Dec 2026 14:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432990;
 bh=Vgt6gf5CrBxnHtIHC9Wz45CDM+qNd9wiqmAz5XtSQ8M=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=U9MTAAx8FnuqDHWlL0Qas+bdg3t9bRF4zcUFx0fVP97mFiIt6vunEVR2YTlS3zRaA
 jWqJ5+8F8fUl+76HoUKJRt+G3anxSk/PeuljbSbAluuoXw5PkvRlZbQ3a08+eEvoUY
 fY6BjGcqLBuXwD+8zcE7lE8MDi5I7qJ4pYFp2UiR5NwmOeCQOBIQ1nWI6iwCZ9tNr3
 ikNClrXQlHNRa1Hr5i1IyhqLyia0nFS+lmliRoPO5a0JL8N3ZuLhxpPltA7ptF91JZ
 CioxaZeVIIAz4yHPie/1R6QUKa3FikjfDkYEOsStgT3EJ3pKkjtcGwByyr3sh62Qvk
 H9bPn0PVtGM0A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 6/7] test: fastboot: Add test for block partition
 table targets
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
In-Reply-To: <20261216-fb_gpt-v6-6-d13d53e8806b@oss.qualcomm.com>
References: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
 <20261216-fb_gpt-v6-6-d13d53e8806b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:56:11 +0100
Message-Id: <179743297179.2057328.6344504444730578450.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=824;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=rbWoyOyZNpxL0LAgbf7WzoWcvKd+pQu2YD2g8DN5Bs0=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrIqaSrRGDgMDotmj19RHFDD85FgShwqHC9/iS/
 PlRGQPnY3mJATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCayKmkgAKCRAZDR20Zk4Z
 NV75B/9kJ9JILtHzdv3SXquImY6ir1u7tblidgW1OmfnlMNRkwTBvU04+15LVK9Y9LsiiF5LbE3
 PyXn2a7SLVjME9CQ9VXDr7S9Gmk2ooOUOQn0Zj+nojZ4XrahhWWRlK6RTjAt2nbfRiGMYMy2Kqj
 n2oB2Dmhq6rWKTnp6cbmvLr2TJd/b+sxBpHBW+RrG52ZkkS3raIK7wIssnQvE0qHmfqB2pRKZ1U
 g0t8S2bwmcBUZy2bVTLihmTe3bn0s6peNd+w4r7Z2EppSUCMitvPTB8Z5c+0x80DiJUIaAbd6Cz
 8oXwsxSBYZP4G52JtY6qQxuDoVMSF2c+GOX+EVjpt7gzQMil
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

On Wed, 16 Dec 2026 17:47:53 +0530, Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com> wrote:
> Add a test for fastboot_block_get_table_dev(), covering the default
> device, an explicit "<dev>#" prefix, names that are not a partition
> table target, an empty or invalid device prefix and a missing
> interface name.
> 
> Sandbox uses the MMC backend, so the block backend cannot be tested
> through fastboot_block_flash_write() there. The test calls the lookup
> function directly with the "mmc" interface. Lookup of ordinary
> partitions with "<dev>#<partname>" goes through
> part_get_info_by_dev_and_name_or_num(), which is already covered by
> dm_test_fastboot_mmc_part().
> 
> [...]

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>
