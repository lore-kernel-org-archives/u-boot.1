Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24085606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 03:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0/i0uk/z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIYnAbb9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E156A80ADC;
	Wed,  9 Dec 2026 03:06:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2VpHAQD1d6Fm; Wed,  9 Dec 2026 03:06:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0C4F180AC6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796785563;
	b=pQIlfZe6jggoQCqhElqPLnBmbjcgfcgN2DEu2r5bk6jiNFXB8DsObKFQ62AHPjy50Wxr
	 u11Roe6JMn2R3JKOwh3tFHserim08mrUAaCDSHX1hgcWe/X7oQiZnJiRmv32a0frTCUYO
	 vlMhwo3CcQJnY56wpwn4vBu058lqbrMWrouvI25El/YrbQFfF4VuRmOCgh/EbhQG+fqre
	 FH64ZtZVqlDLjcpHGF4Rl7DNtMyZp6YICxWAteUyMyDoffQGhpLGmi2V8S3AHFfBrhmc9
	 eKNOFxIQcr8qhm3jw1XZs4tyPWu50Z16mdo7d+60f+XPClurUlKcm8AfqPMXz537rMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796785563;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ir/LAv/cb96kmsc8klNLd5JyP4ntVFXw4aShbNlsqf8=;
	b=qS3ln3Zr2aW+TQxCK8mpN0tv2zKJgzQ7rmb+pJ4wW4KputD+VPxDcDakVhZjVFd3KS2f
	 6dOiCEDZ6wuGXDDqdZniRdrfGTYMBkE/rtaTlxGKhTJo5IemxpUDFvBoxR8qUPSylLFwl
	 zTeKj5pAgTS4eYuhF2xwxiIe87GuNNGBYGgfbn51JFj94oczSOzu0pwddJzKbMiSDPnk7
	 S6IWSPy+nfSnB/qCIC7y87whZidznG84dLXoFNa9sUyl4u7+h1OpkBpIQH60MI/WSz3q/
	 sHappyuAr18nvMzrq8cB5sUcLrQsqYcFBKL2Gna8tWBVBW5yC9/0O3VBnaXd134A0AA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIYnAbb9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796785563;
	bh=ir/LAv/cb96kmsc8klNLd5JyP4ntVFXw4aShbNlsqf8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0/i0uk/zTETFBUED2YN+OjSwI7PKgbrY/b5K0jIX5Wmuez3aRGvbZiyK4zAKyNPDQ
	 D6RSLZ2SzB02D5N+i3qbXjCDq9rKtaaifzZykoN29W0TuoaUVVCaVzBWEYP+5UoF7u
	 3yAsGdmQdCoXY2Uu1gkUi8qJN4FVnVmina0cnAoUqFHXbaxPcUa42Rleoxyv3pG9Os
	 kwytitdbmbiqT4Yd4TacnUJrl+rmJbf+YQged7W6VHslEIVnjfv7IghT0pL8DCYAYR
	 puJVfINgnYPHqhT7P8mM6xL7j7z+k6XgM9OTBq+zF74JCfTy2VR6L7Avvjbav6vLRU
	 L08SWQndf0OmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0C4F180AC6;
	Wed,  9 Dec 2026 03:06:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 63EA21BF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 03:06:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4980480AC6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 03:06:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CBdHlX7vAWKq for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 03:06:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6F9B780ABB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=KIYnAbb9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6F9B780ABB
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 03:06:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8248A6121B;
 Wed,  9 Dec 2026 03:05:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A86CC1F0092B;
 Wed,  9 Dec 2026 03:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796785558;
 bh=ir/LAv/cb96kmsc8klNLd5JyP4ntVFXw4aShbNlsqf8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=KIYnAbb9LkLfkc/MZ8kPEw7B66Hp1vWTfLF9MxV2KfLwnt4W8GJJVsP4S7J2ibTHu
 BJC5pS+dnNYQR4Mx4L+HArKKYPVDYqKy2GUNWY70GIOre4wrnpIVW0ipeAp07hTcOh
 WawMd45ndxiqlUkPcxGApUCnR8GeZ3FsE9vN+bqXBKxBb7u6Sl4VNg/qglKpOppjL2
 g/yglVfxcUAMVEU4m6t0ecKg/FwT0c65xFpm+pnEHNDgx0ZeZhMm57q+asQhJgI1FO
 nLwdc29443hIDxHm4bcBtb1f25jr79ovtNnyqqRrwy4y1xTNC+LhjtBC3NQyAEA7l6
 ozPFjWMyk6+aw==
Date: Wed, 9 Dec 2026 03:05:55 +0000
From: Yixun Lan <dlan@kernel.org>
To: Julien Stephan <jstephan@baylibre.com>
Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>,
 u-boot-spacemit@groups.io, u-boot@lists.u-boot-project.org,
 Eric Chung <eric.chung@riscstar.com>,
 Huan Zhou <pericycle.cc@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH] doc: spacemit: k3: clone the k3 branch of OpenSBI
Message-ID: <20261209030555-GKB170650@kernel.org>
References: <20261208-doc-k3-fix-opensbi-clone-branch-v1-1-b5d702bb1bab@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208-doc-k3-fix-opensbi-clone-branch-v1-1-b5d702bb1bab@baylibre.com>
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

On 11:05 Tue 08 Dec     , Julien Stephan wrote:
> The K3 support in the SpacemiT OpenSBI fork lives on the k3 branch,
> while the default master branch only carries K1 code. Following the
> current instructions builds an OpenSBI without K3 support.
> 
> Clone the k3 branch explicitly.
> 
> Fixes: ee7bd2529853 ("doc: spacemit: k3: Add Pico-ITX board")
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> ---
>  doc/board/spacemit/spacemit-pico-itx.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/doc/board/spacemit/spacemit-pico-itx.rst b/doc/board/spacemit/spacemit-pico-itx.rst
> index 18d11d6671b..7cbab7156a4 100644
> --- a/doc/board/spacemit/spacemit-pico-itx.rst
> +++ b/doc/board/spacemit/spacemit-pico-itx.rst
> @@ -20,7 +20,7 @@ Tree blob. OpenSBI may be first built as below:
>     .. code-block:: console
>  
>        # Clone OpenSBI fork sources with K3 specific patches
> -      git clone https://github.com/spacemit-com/opensbi-upstream opensbi
> +      git clone -b k3 https://github.com/spacemit-com/opensbi-upstream opensbi

The K3 support was already merged into opensbi mainline, see
https://github.com/riscv-software-src/opensbi/commit/cca121056f0cc26aa8e9c30b3a277cc09f6ad3db

Let's use mainline's repo..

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
