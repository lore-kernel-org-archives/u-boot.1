Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3716606A684
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 02:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CK8COATu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6clsIZx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F009B60712;
	Thu, 31 Dec 2026 02:23:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zucWuyMAjFdZ; Thu, 31 Dec 2026 02:23:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 21449606F7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798683802;
	b=kQG6DzdkVe+1hE8tnr+2dZ1BywnQCY5bsmp2//9QC6ZHwqoBk5HnZlu1XCsvEPPQeSua
	 CPsU9Rk+4FYfoanpKCio4QdXCv0PGJBzNlYGcpPxV7A/5UMkx+bwfDq6p6Jvc2I2j6B79
	 QD9CEot2A5AP7DjjgpqlYiALIzSFIxlM7hlOm86D8Eu/V08uJXjJfg5nVeQ/0Pro1CR8F
	 kC47hyAJJqHWqlZUaSd5qaROHLSMdU4M2rv6gQ4Pz+z5oycTVm+MUtW14GdNdvQsWHXA7
	 XEwxklkTYEos1XDJ2YuwttBwE5uty5td2E4loSKf+rDFjZYGsP93kBuAh8NkqtJ3c4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798683802;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=y62jFg7cDqHhFfY3zLDllxu1l2C+9KFiXUZN5r1S+hQ=;
	b=EeSq3ThB2Zvqh9VxSfzOJv2ov1ehZkVAlVzU2slYEiVdbtFAbZmn28JuxU36CFNrA/61
	 XwyQN02sZ/BZ9GFL7aynmasRXsPahhcNPjljLYXsXWChOobejQLJBSRmqJmvp3sYzrXzr
	 T5Zr4g4H9tJsfoIqwam6Cwy4HqtLA3ecRdziNj3+1CPcmdetgdPq4Qj99hoKCpEnYoQLr
	 hVxWZw85lN1x16O/88zMjw2rnSk/IKT2hd/FwtZkNOJLjDNGBOc+FOKz8flsaPrMiqSA2
	 8dVdpA9+220TTkmMlNNTT4fy6A7rCmkgzIqIByMZue5F2V0oxa6+rvsyRHC05bFxb8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798683802;
	bh=y62jFg7cDqHhFfY3zLDllxu1l2C+9KFiXUZN5r1S+hQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CK8COATud92Cb4uG90Qc9tqT4uhFAR3pWHWHPJx3+EBZT+rXgNHcrAT6GSGd98VVF
	 Nib44fByCSMZKCPXgJT8uv8E1DGC5Xa1hnUyFQfcQJoLnItrQgo37Y48Nmk2jvBuy0
	 MvBfaMxvnpTtX6gPBQpytjJSKNjTBvz86y/XzBYiluf/dzfOx0XXYvahtyeGISjPlx
	 N/wyOkvVuwXFCJwHG5Lt+tRRu99gzkikTP/qrdqE+TWpQONF/BRWozOH4Hfjw2Zxxc
	 2fPnCfmviDwYW5ojKVAjuN7B20XgcpkrEQ0E37NOx2Y/usqt1K9fw4hqVnQNloPuy2
	 mOTu+v7fSNS6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 21449606F7;
	Thu, 31 Dec 2026 02:23:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 914B82DC
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 02:23:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8009980834
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 02:23:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Etiw8YoMg5OS for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 02:23:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A125880818
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=a6clsIZx
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A125880818
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 02:23:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 10A9861159;
 Thu, 31 Dec 2026 02:23:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4133B1F000DA;
 Thu, 31 Dec 2026 02:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798683796;
 bh=y62jFg7cDqHhFfY3zLDllxu1l2C+9KFiXUZN5r1S+hQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=a6clsIZxo/6n8OqS+n8h0+mBsh5nsntw1+ajKM7Qf7t5dHHpGZI2dYF4UGPKj3Lik
 HKZ0RLvNHh7Cmk6bCh5weLPe05SI1AC9y9j8Ke+cFmkvVBsCkDcI/wBdKG/Le/pNSs
 x4NO/9J0xH4IjGp548XjG1AFWwllfRbOgLoFzcJFpu2XnWPXaOCwHKPD0oXjwdqmEt
 Z4jlXq3puu/bwYh3xgPfmUJEvjlWf15rMJIt8IMd4Zmi6kGY4ddBlHl2OnKbhfwIBs
 7yLjsPn+BuuvimlI9x/cdfM7YpiQwWwK1/Sb6+oDiSdRrPdd+4yQZHeHKXq1FSDyOA
 9c455SWcqRlYw==
From: Yixun Lan <dlan@kernel.org>
To: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: Yixun Lan <dlan@kernel.org>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Raymond Mao <raymond.mao@riscstar.com>,
 Hiago De Franco <hfranco@baylibre.com>,
 Michal Simek <michal.simek@amd.com>, Guodong Xu <guodong.xu@linux.dev>
Subject: Re: [PATCH v5 0/2] riscv: Add an FDT fixup for M-IMSIC/M-APLIC on AIA
 systems
Date: Thu, 31 Dec 2026 10:22:56 +0800
Message-ID: <179868360054.394737.14606348807864485920.b4-ty@b4>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261209-mimsic_maplic_fixup-v5-0-5d363ddeb328@oss.tenstorrent.com>
References: <20261209-mimsic_maplic_fixup-v5-0-5d363ddeb328@oss.tenstorrent.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 10:35:55 -0600, Anirudh Srinivasan wrote:
> This series adds an FDT fixup to have S-Mode U-Boot mark the
> M-IMSIC/M-APLIC nodes on AIA systems as reserved before passing the DT
> to the next stage. This fixup is behind a new Kconfig symbol
> (CONFIG_RISCV_AIA_FDT_FIXUP), disabled by default. This symbol is
> enabled for the spacemit k3.
> 
> 
> [...]

Queued in SpacemiT Custodian tree at 'for-next' branch, thanks!

[1/2] riscv: Mark M-IMSIC and M-APLIC nodes as reserved in DT passed to next stage in S mode
      commit 0edbae434105192415c260b03e926a33bf3bb1c7
[2/2] riscv: spacemit: Enable AIA FDT fixups for k3
      commit 4117b902b093450bfeea84436f442b65666dc6e3

Please note: This branch may be rebased to a more recent mainline branch
before the final Pull Request, therefore the commit hash id may change.


https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
