Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D38606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H77a6+Bc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAj3qxqK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A78DC6083B;
	Thu, 10 Dec 2026 09:51:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wr9jwL6Hc2Cn; Thu, 10 Dec 2026 09:51:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 03E0560787
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796896284;
	b=YtFV22D6VslDB++bEcr0O3N9TnxU9Ge1N7xni1+jsQyp9T4vLJFeg8dA9IXtynz4HqMY
	 nhZbzAKYOmrgc/M6sb+9fA30Oh95EGRDfVdGV47vNOO9JwcrZ1zeIINtJpZIRqfDyUsqT
	 BI70k6Tfg2AyJrrt2f8NNzVOzPf+gbC49wXODt+s4gjBaAfCVAptvkkVzxRfmDGvh4FcE
	 q910t5qKi/H6Mc2pvc6g1R0+pX/rtKnyI78OUjz2rpvGFZ/t5xyuM/mjo+TgUOZkVNEL9
	 djUM1vAdUdU6KOecis4zVRoig1mZuU4fDxpKtWpJjnOZIEbj8HY2B1VquUvG9Pt142g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796896284;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Kis2HvZEjXweoDIhsFi6U4ii864tpQFDztt6oWGQCgs=;
	b=WIjgvIDmoBNH07Nq8w9oERAN6d6ZC7Jdswuq8TgMiAH19aFLdElgAO73rOE5qymNVFtE
	 i7sQDQvi7MUqD0xYigntcR6c88Zymj6doajZlBhwZCjmYELSgYdvUx399LBRrBXxOPsLc
	 UvJCqRopIA0xRJNk8ohdVInmuXSfx5hmtqjGI/sSUAobTUvA2OFmLZKenRn1u0s8BrwIC
	 O2ywSzNIPzlZqwB6dICRZDPLFEc+ajK6CgmOyBGBjl2EE8MtbKk5ubSe6JElm9yl/8uDX
	 eQb+1RBKZWBUo+KbxSiEu2kXNLLVAg10EA8D9Iub00RQQ7LZQU9wHUbLwhZ2jLks03Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAj3qxqK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796896284;
	bh=Kis2HvZEjXweoDIhsFi6U4ii864tpQFDztt6oWGQCgs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H77a6+BcwAdmH9VOYJT8Q/d1XNMN08mMmeuzOBWRFFJEKelYvI99UFoQmhGJ60gYp
	 MRVYfgJHn0UTprWban7eP9dWhXSmu/9xWMk9SKb06ZtvpsnEfFI35RRxUp26yvfXAg
	 Uqb61PLyYVxt7Vwuf8QlZFpoL6UBQYFiEq6aXhGJjRI3iNnc+G2O5n00ZlW5pKvAtE
	 aAXsvPSx8Nv+pK6LmVqheX3SWAJCH4NUcNwir+yQTJHEfPTBDj24JeteEDX7qUCz+d
	 fBJVcMCc1JdqLBYRjfMFRz4hDY2+RA/56gWLVkRnKKVrvLjMGyPIs/dQBJJaSrfq2B
	 sacNhOtnofJ6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 03E0560787;
	Thu, 10 Dec 2026 09:51:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B791A372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:51:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A9A7B60787
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:51:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F9uj975mCdK7 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:51:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 071A2605E7
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=nAj3qxqK
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 071A2605E7
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:51:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BF76D41FB3;
 Thu, 10 Dec 2026 09:51:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31F5A1F0092B;
 Thu, 10 Dec 2026 09:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796896280;
 bh=Kis2HvZEjXweoDIhsFi6U4ii864tpQFDztt6oWGQCgs=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=nAj3qxqKHowVOZQ+5hhW3KvkyJxf4nbYYBzjPA+nMVqNYtmL2CoAuQM57X9noLIKQ
 ld0aQYeeOhN5GjSQa+P9XjxDPjwjKmFAr5kxPtFfRMMlk/CT9AfqZnIlNiAWlY22G2
 zH/A9JmFtUT+AoAgQhoENGnMoBSj7BRVt3SEEl7aPk0lUFBttNOOZK4knrV4PEs9gC
 YUKXPHSPXnef9tNHXwu8Zen9bzQH3s3WBlIMRAzhwCLuOCrzqbk/af5r3uDM6/mVog
 Mf/NDMFSCzyZj+6avkxu41TJUh1+nF3usmVH/a0XupOcZWTCs0HxguOMm8cNlLz81v
 /xYlHhubPNdug==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/6] fastboot: block: Fix NULL check on
 blk_get_dev() result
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
 Vitor Sato Eschholz <vsatoes@baylibre.com>
In-Reply-To: <20261115-fb_gpt-v3-1-7ddd7ef832f6@oss.qualcomm.com>
References: <20261115-fb_gpt-v3-0-7ddd7ef832f6@oss.qualcomm.com>
 <20261115-fb_gpt-v3-1-7ddd7ef832f6@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:51:15 +0100
Message-Id: <179689627552.91736.807913961341694651.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=546;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=7nH9qx3CrlKJvRVfw+Y3zDOdSju5jXWGdPJR2Bebl2M=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrGnYWj9EBhhZcXKOyp90HszE1tr12nj58Ismjt
 P+kZ3AIutmJATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCaxp2FgAKCRAZDR20Zk4Z
 NdGFCACGtOoFxOQeCJEUGw8hXu/e/8ExOox01mb4gBC2V35DxAtN0wRPIRCb8HGC4t8tU6/vtpt
 u2n4IEtIP8XMC+dN3czvsVnUg738CYUKDIDBDshGK4+J1xedQVQV2JGIue6cG5zfUhQdoM27L7+
 MQLMIQtidjj/XJ4noVeYR0mvG1gsq/RuMYuvy97BlacMuf3pjFgVDXmtQLXso0sHPnrvO26btER
 Vo9nK6xc4kHVjMLtpV6PenkiCGjGgaopMUatzz9C5soy8IfvUgKMmDdPO39MDLZGCKzO/G2mXgK
 gHDeQu/LCkA66FtJt4iMtwEzxWHbbXbbvnOaDJKyPdZ8Q8sa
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 15 Nov 2026 16:35:08 +0530, Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com> wrote:
> fastboot_block_get_part_info() stores the result of blk_get_dev() in
> *dev_desc but then tests dev_desc, which is the caller's pointer and
> never NULL. If the configured device does not exist, the error is
> missed and part_get_info_by_name() is called with a NULL descriptor.
> 
> Test *dev_desc instead.
> 
> [...]

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>
