Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B52606A334
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fHy50vZs;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iNu4NhdS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D4C660A81;
	Tue,  8 Dec 2026 15:35:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K3JNFgWh01ph; Tue,  8 Dec 2026 15:35:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D27FF60AB7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744102;
	b=Z1CkcS+xmip26Z9YwFP9rJs2z0uV+qrUM6oMjkTL8Bp7unViEYc6T3ovndUtmMMkFagr
	 eBhPgxePuKfjR+nplp1CQJlecSeaAabKs25nwbYnoHIK+KpMtBp/A8ssTo0asnbol1Lwv
	 nK5CClDbAiyYNAHrAKRHFA8EcK1XWWvQsdZQOv7LiUvSFu/yLg8KA9ljVZJO5okHbQ9J0
	 oD3p7XfMmVHrXG5TE7sY+o0LDXhg4rydw9u4JkwCCuk7DQt/t4hW6Upc3rox2yCNrtobq
	 4YByIw+ZJF743nss94xYPU+cE1Y6GTi1LDMmnZGdrnJBd90S3NaRQM6f1rtiSZrnzkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744102;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GHYInkq4VeDYthkITcJWTl3ipMOOGQV4eBcd553mJcs=;
	b=ho4zmxezP93VPBnUzOnKHYUMrQaRmo1cfhUJeEhnCCRyFtIaqurKvhbxR54ZxfywzXFM
	 F536gxD0tdclyAvI2HXDqL5hOMsM4q3dooYtOcuEMdG849NKXHyO0bf02mkA6CSbJpPdZ
	 4x2FQauYxdoGG8rCB9yu4MP4/XwsaXxCxP4clDv6wGZ1ODbSX4iJDCK7Mvdhk2L2fUjH0
	 cuUByBpRyRV5KZ25n/lNK7RlmkyI5fNcCZfiAAeCGl7Phk+/z4b7ATblIUfu62Ne8GF2I
	 j86PVrAm1DGO3Xt0Zc76s9DkzqhGtc/TE00n4RfuxHijlkWj5wFP+DYa3K/qSxZ84MA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796744102;
	bh=GHYInkq4VeDYthkITcJWTl3ipMOOGQV4eBcd553mJcs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fHy50vZs0ix/xlKbHvANMLv+l4u4MVlXBzMaAmuWtpoRCoYWjsR9h6eUVOlrODJRF
	 xM8k+BRbCVkbKb7NmX7ljAqBwxUPGqGVz9Ntsd8URZVTMX0iElbPlNprtN6qtyePqT
	 CwgeEKF1JyWKfqPiHrbvcbFRBFikC9eSBmMonw13i+t+zucop4YOpx7ZPxkyeIbzpS
	 /whFX6cp+pNorwIWT+Oe2EWxClxrCtBPb55DxD1fqUm31cO66WjbofdSoKdWWtEhPC
	 a42k4L/JjekMFpD32HRvOxO07N4b0ImPGylVTwPvRukexBIhtlatoSTDotvoRXR2tn
	 LvcgxtlevBujg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D27FF60AB7;
	Tue,  8 Dec 2026 15:35:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B209D2FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9847780E5E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZDWfigSzqEjH for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:34:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A978B80E57
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=iNu4NhdS
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A978B80E57
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:51 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so42790325e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796744089; x=1797348889;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=GHYInkq4VeDYthkITcJWTl3ipMOOGQV4eBcd553mJcs=;
 b=iNu4NhdSDve7PklpcHC60B2+Tof7T7wK/k68tN0LQh45vziz2+5tm9d9gbd5Qm6DqY
 X17+J0g4FsVsjFeHLtGfxlK2bgWbPRjA1d1NIXahemKGi6INMQFAfqMDHVJX7re5Ik+6
 CYZXdrAw33RAog9XuE4vCfsnvLQNG2VcT7V8B7R+0BoIoZMl7smbpcPNUziITHdLyElL
 46NStSjpXfP7lMJ+WIJ8Wzpi9HaMF8lt1/Tike0U6p0K8/qnrcw+/2Z9bapTkCUM8tkQ
 DHpCYyvxZ+c3RM2v24n8R6/QUyNm7kdCXRonLUc7H5ZByY1rOiGcmzhF+Sjvp54z7EOj
 nEaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796744089; x=1797348889;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GHYInkq4VeDYthkITcJWTl3ipMOOGQV4eBcd553mJcs=;
 b=qTT+xLXCHZyU+QufENu4oOfnovBddMUCvrz2mloUn/VbvPN/QxfGOsYzeOpU91jKyE
 EkbGYUkSYV/4BCDQbnGy9/R3ARU9MBHxbsuOparZ7IYY32dbsYe80bdxNB9iWW7+DEin
 9OgQW0uixAUQOPZpIhVUfpr00gvoM6KdrXyJuX9U3ygjzi8v9VDsXAPXykh5Sjjyzt2O
 VWV3QkcBuXijAE0jwZI81abvPpS8gTu+Bng6sUEONhwy13o7o94gdOPxKBBRtDhOkH29
 c7fZuJjq8P7qm2sN6A+GA/XGpwi7EZ+1LVQl7LFh+dV0wVCg7ku24MdVYfliJwyc3u39
 Pm+A==
X-Gm-Message-State: APuU4Z/tzOzYAWtwSB3gpFi7IIvSOEHJhp0OKFCJ5H8TKc/Bk+cYT+OJ
 H25w2kB0G3f1EbkoiQxk/aCBwuFDQglx+uz+QYBMqeh+Kwo/d/iRAb9iEYWysANDsfQ=
X-Gm-Gg: AZFdTZfCDut5YVILlVJa3w9pHtnolKdZ2bnLycEGbz91fmpnBN8uWUR9WFjnW3N7qdL
 p0sfgigCub5pUgM6qmoe5yN1jZD5Va9xpqX9eH3bFbQE/XoF65R6JeYpx+iBo40wY3Gy68pg+Ql
 ext5Zh/jXSNtjUfhdN9xcS2LNZTVCISYV/s+SzJdxdP2yEmbXlJGJfh9yXaRVSW0E1cplt+ooBY
 p3jnlACAnkzRaNyOEr2u4lpqjKMDONHrhY34f6O0C1RYtc4IZj/Q+HP588DdlW263fiFAlyhAF/
 CwvtxZSjdA8pgYuUnPhRRVpdkeU6I9HXukYU29PeZnr8Ku8KVvjoU7HD/I1Zcmj4/PtVd81/D0V
 KVp9apMdBTCnPUf1Q23Zv3LyX98swu+cMIr9VO//5Tc4yNhWRyhSkoRrIPVdylzME/mjw5Q1Jh5
 TNF4EGPeR9WqTYVkBsaEwuYgzapxXdH9/Cgd3YkN1VEP3k0KKE1MbEQtu1FhHYJoe5ndRN3EWSv
 TffHkFBL8QpWUyyvwUmgYZ4vtKRQjLeiOGX+0obCIiwiQcoKxyalsU3toMD8XTVZbE0OZp6icaa
 xOFHrJVn5Vqm4fyjbhpcmBkUieaC4I4ZaCDcwI2qc9irK9GIJU27TTkKoKdmCAAvmBwHgHNI
X-Received: by 2002:a05:600c:859a:b0:4bb:8711:fcb9 with SMTP id
 5b1f17b1804b1-4bc05e3b5b8mr62369805e9.33.1796744089037; 
 Tue, 08 Dec 2026 07:34:49 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c5ba8bsm102110425e9.14.2026.12.08.07.34.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:34:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 5/6] riscv: dts: spacemit: k3: add UFS host controller
 to Pico-ITX
From: Guillaume La Roque <glaroque@baylibre.com>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261207-k3-pico-itx-add-ufs-support-v1-5-d806b6d2db00@baylibre.com>
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
 <20261207-k3-pico-itx-add-ufs-support-v1-5-d806b6d2db00@baylibre.com>
Date: Tue, 08 Dec 2026 16:34:39 +0100
Message-Id: <179674407999.208986.16084412656853256219.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744083; l=565;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=sZr530u3BsQPT0ax8bDictOK1U1RDEctYLnZ9K0GfzY=;
 b=98Wn4ipu+yqWWiZiduHEO3GyqxjHEVbaeXZmnAQ65z6xAHZW+uEuwH/0N0OGsPoGbZsaLoj2F
 qa6qM/G1KqSACaEbgdThuUEZwxIX3xShIaEIhuAktTpWtKNvLFSFgD2
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 17:18:59 +0100, Julien Stephan <jstephan@baylibre.com> wrote:
> The UFS host controller node is not in the upstream k3.dtsi yet. Copy
> it verbatim from the pending Linux DT patch [1] into a U-Boot specific
> dtsi, and enable it on the Pico-ITX board.
> 
> The dtsi is included from the board -u-boot.dtsi as those are pulled
> in before CONFIG_DEVICE_TREE_INCLUDES. Drop it once the node lands in
> dts/upstream.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
