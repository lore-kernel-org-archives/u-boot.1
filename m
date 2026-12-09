Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C251F606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 13:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aPlsboe7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHkF/O47
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EC5AC80857;
	Wed,  9 Dec 2026 13:22:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XO6rG_NbEJnZ; Wed,  9 Dec 2026 13:22:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0DA8180835
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796822557;
	b=rumbu0/pp4mxsWn0d4tGEvnfmEPljJ9kLKyukF7h5B6YA+SiuYi7SpvxhB7MijWbjRgL
	 JzTBEk9JqMfAx8nzA7me4M9rBcTEAptlQmaP38LHY+n7sdNuFbr/NrtmPVeVwGKHn1Udm
	 PmD7w5FanuKVxkmfLTJvACZN5f/ZmUbLsV5w9xDUyEk6oU7YuT+DR47pafsCBe3av8Qkh
	 9r8Xm6SbYabGYmEzOm0i4DP9wZ71ws8bn4djonyhaaIZSff/r1Q+4jZ7rgEF/TB5KG7Iy
	 8RteItmZKKxUmE7tD9SqSTDVHOIDMyaZB03w1e1gU5P5RNJMK1ogPNxgTKnZG5A4arg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796822557;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yGSrURC6HI5ogkqq24zZqSLQ7YNIM+tyhiKLa8KLHmQ=;
	b=FUYhSRPrrDMrMdUKGczcxvE9wZSmByVvuCyG/Dl+krd4fhhOUzrn6OMhGfFFJAlMI69C
	 OMsXH75WkWq4Vp0Z6lM0VCNs5a7iLDoqnNmsbrtzfuoovXH47aX0JsDe9pyLh12nezujY
	 ynEOcBb6XDYAjOhSeR2PGj/LBQ4qGio8n0lOM07NsuUdLbD0tzjXbcbGyknPH68DdeG6t
	 K2n2v88G9gIPPDMWKfLX6MlDd+rmRhmkeQGpQI6BdrmjISwSqNN1cNbWxjqbEGqBgMgYV
	 qOh5Fu6qMxLW7rx9vZtmdKx+F6QEeYF/6g3fSz9IfIPt784RxQE/poO7YwyoVqJsQiQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796822557;
	bh=yGSrURC6HI5ogkqq24zZqSLQ7YNIM+tyhiKLa8KLHmQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aPlsboe79icxjCywPM/l8ADOIFLSb/UYaHFFkyDm8OeTjU5Uu8+Ym/kCFquZKBNKS
	 yhrpEO1ppU4Dx6Lo1Vtw42M7iOr+ZEG9nIUwhsCWZGgBsUNztz2Br5RWF0X8iTh5S7
	 TYxUPo0lmFIsMbpUtH/remZlD0eUEja1IjXY2q1gXSiUK13IYqdqpI+oYDINApjGHV
	 bbOyJ5aPVsYrcON4wSOrvkqHYp/cajHcNVskn1qdSQvyGTkAciKf/6RRhkoW6bUbhB
	 rbyonvnBKn4Zb6uV/PiTABL5n4PiqHbr8Sr4YWRcQe6Z8hYZ0X3cpFl/nT5KKHBsvf
	 ZVWZvhqFhLGeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0DA8180835;
	Wed,  9 Dec 2026 13:22:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C9828317
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 13:22:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BAB82400FE
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 13:22:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lee7u0jls4Ey for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 13:22:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CEDCC40076
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=SHkF/O47
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CEDCC40076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 13:22:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5AC9F60E84;
 Wed,  9 Dec 2026 13:22:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E59C1F0092B;
 Wed,  9 Dec 2026 13:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796822553;
 bh=yGSrURC6HI5ogkqq24zZqSLQ7YNIM+tyhiKLa8KLHmQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=SHkF/O47e5NO+cw3E9mgbKxIhyINc9WZKgImFynJ6dUuOp/xmh5O17b4jLgS7VBVG
 xVV6w3NtPVbO6UJQ0pls36vkBBnQoW+em8nFDI1O4BbWgGVGLdYaIuR9pLEJCs0hm3
 HwxcHR6oYyCB2aEAWpm40EoPohqV6F7KraEhxV0q0lXQ0NmXK5zdQiEa4QJlOzAb03
 CBWejdZ9RQPDl6DLUXXJCRns/w6G3bX6gWejd/hQ1A3ilcbrRYNmvjIfONvcNu8JHj
 UV28Nbkh3amelKyqNE5gkANAPNjhlNGKJGJZZzW5YcCtJdl5cjpc9iaz0etp3mJBVU
 1CkUKcF3f2/MA==
Date: Wed, 9 Dec 2026 13:22:29 +0000
From: Yixun Lan <dlan@kernel.org>
To: Julien Stephan <jstephan@baylibre.com>
Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>,
 u-boot-spacemit@groups.io, u-boot@lists.u-boot-project.org,
 Eric Chung <eric.chung@riscstar.com>,
 Huan Zhou <pericycle.cc@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH v2] doc: spacemit: spacemit-pico-itx: use mainline opensbi
Message-ID: <20261209132229-GKB94693@kernel.org>
References: <20261209-doc-k3-fix-opensbi-clone-branch-v2-1-ec0cb3b0c75a@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209-doc-k3-fix-opensbi-clone-branch-v2-1-ec0cb3b0c75a@baylibre.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 10:32 Wed 09 Dec     , Julien Stephan wrote:
> Currently the documentation points to SpacemiT OpenSBI master branch fork,
> which does not contain k3 patches, so following the doc does not build a
> k3 enabled OpenSBI.
> 
> The K3 support was already merged into OpenSBI mainline [1], so use it
> instead of SpamemiT's fork
> 
> Link: https://github.com/riscv-software-src/opensbi/commit/cca121056f0cc26aa8e9c30b3a277cc09f6ad3db [1]
> Fixes: ee7bd2529853 ("doc: spacemit: k3: Add Pico-ITX board")
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
> Changes in v2:
> - K3 support was added in mainline OpenSBI, so switch documentation to
>   use it
> - Link to v1: https://patch.msgid.link/20261208-doc-k3-fix-opensbi-clone-branch-v1-1-b5d702bb1bab@baylibre.com
> 
> To: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
> To: E Shattow <e@freeshell.de>
> To: Yixun Lan <dlan@kernel.org>
> To: u-boot-spacemit@groups.io
> To: u-boot@lists.u-boot-project.org
> Cc: Eric Chung <eric.chung@riscstar.com>
> Cc: Tom Rini <trini@konsulko.com>
> Cc: Julien Stephan <jstephan@baylibre.com>
> ---
>  doc/board/spacemit/spacemit-pico-itx.rst | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/doc/board/spacemit/spacemit-pico-itx.rst b/doc/board/spacemit/spacemit-pico-itx.rst
> index 18d11d6671b..a256a69b299 100644
> --- a/doc/board/spacemit/spacemit-pico-itx.rst
> +++ b/doc/board/spacemit/spacemit-pico-itx.rst
> @@ -19,8 +19,7 @@ Tree blob. OpenSBI may be first built as below:
>  
>     .. code-block:: console
>  
> -      # Clone OpenSBI fork sources with K3 specific patches
> -      git clone https://github.com/spacemit-com/opensbi-upstream opensbi
> +      git clone https://github.com/riscv-software-src/opensbi.git
>        cd opensbi
>        make PLATFORM=generic
>  
> 
> ---
> base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
> change-id: 20261207-doc-k3-fix-opensbi-clone-branch-a54d7a3f1e47
> 
> Best regards,
> --  
> Julien Stephan <jstephan@baylibre.com>
> 

-- 
Yixun Lan (dlan)
