Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3014C606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 00:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aDRTw4W4;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AWRRcjOK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1FFC380C6E;
	Sun, 27 Dec 2026 00:17:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qyGoTu-OV97d; Sun, 27 Dec 2026 00:17:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 96F1080A82
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330670;
	b=kgiMxULE8f6yID8LgzkDc664Eql3+sOp4xg9JAcrGufPA3FFWbAyV5M/FMeeJp0amdAK
	 WGP9NROl7THtDAaCEmMW6WS/pCB29L0PFkjn1UCHtjiEfI8m1TfyvFcvVkWnN0DosEd0z
	 Ih1prtOMFG4swZ3FV6Tnm0LfR5Br9je0kXZaPLYzITh4RF/f+JiQ7sQw/nZFfxYTssxeM
	 jqOl1rzK9/T3x4PKnpWBUSWs24BNhX8dMhSBAQJytgXhvYIXA1kfli1uGLyCbFqqsAxLx
	 wSIF/1LDhpRBxqCLdfHcEHnYosJQLgnyw8MN5WqtxpXs3i5PVLKtOW8XoHquUviqXEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330670;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=A8gWXtBrNN3rexb4vxg/F/SDSETDDozzEkFb4vBjkoQ=;
	b=R3YF+kNqObF4ZeC0QEgHS0+fwwuGjaLdHGkz2CcXgpHEC8xlSPlOsgDAL4tL7UdsLQeP
	 b1FEeQFF6CmC7SKMTpZX0vkzxDo7bemhaE9edL88wTwlGru88tl16CGPUr6Uom/IhB8Ot
	 hmovZmqGwD4+udZXAKaG9nFADaiMcVN7HmqNphUGMMeyo58hu6BBLpoQHHEmaHP6ZNuZm
	 /Adqjl993QOaVSmeA2qWT2JrkL0a69mRmLUU/X1eJaeCpjuwtIfrBhB/gk8vi8KJxh2W/
	 TuOkJHLBZmdDLsSxoAXbVmSiia5RS3BOOzbFisNRUfETuiq6FW+otQqR+myp3PSiNDw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798330670;
	bh=A8gWXtBrNN3rexb4vxg/F/SDSETDDozzEkFb4vBjkoQ=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=aDRTw4W4hYNeSVAXC7lDO+I/8dvyzRXHPCjLTRZbng/b/kd0aU80Nwo5GqXtpFjpk
	 ghCI8A9RRfk8VCCJULE8LuaL39pWBMkzC6+G0TFGLKQM8263qs6NDwfya6RC2f5Wag
	 Idc7Zu+n6jugVgDpToS1UL2FHrd8zXxt2Ba/UEm3s+nbzifFq5sDARCbCBNQ01o0Cu
	 owQFeXDB2J6oiYqCFI+J0NjdJQQtZ2jBcKqeq2fFljUSfHFU+/QXFrC+liKqVrRwYJ
	 sOi9Y6SfBejhy+XtlN7aGMOcK8FOw07/dqq8S1Um+nUqA0UeuWnIefobVuvBQNQAef
	 DlA1vTAqAUe2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 96F1080A82;
	Sun, 27 Dec 2026 00:17:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C982443
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AF20E605EF
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s_E7KR9gd6CH for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 00:17:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0DBAC605DF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=AWRRcjOK
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0DBAC605DF
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:46 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-7215fde316dso2292358eaf.0
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 16:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798330666; x=1798935466;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=A8gWXtBrNN3rexb4vxg/F/SDSETDDozzEkFb4vBjkoQ=;
 b=AWRRcjOKKbvMtW+OjusP24htNICUQzQVL9WWUF3pZL9wqIwIMXPkV4Lg7w+kV1BuXF
 rKEidCvu6x2bf6d1yWSDp8dxb9Pv4/XQhfzftmjajyFAqEW1O575bMrBKBitY/nmoU8m
 X/VrPtAvrFNGEHQcGk4EUYJiIc5MdRbbbVBKRjdfucnzB199fzj22Xeb6MV+7vI6wT0E
 XP5ewItGmu4HhX+ncr/qewtsbVp9b6r0pieGgnGBYCCcnvbXs5xYGiIIhJjOk43kYt67
 /SmQ68GZlQDzlwq/P0wdkJe02bK+cClchpy4QCMwAthDYRGhVs7XoZ/FOcLxUKliIrWn
 xzXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330666; x=1798935466;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=A8gWXtBrNN3rexb4vxg/F/SDSETDDozzEkFb4vBjkoQ=;
 b=IkuegBLKn1WqDpRzH0C3vjE8Dxk8pxMLkMQD9inq8hJil3WSEQZnpNxU/IfksNIfPv
 Xxvi93ODCzfTzuagXRtKRFeHlOigl/ANvVYvhqtVDL6gDUWErJprSAWcIYGGEAUnYNad
 TuHt3+dtPegFbZunissAQ6Pjq5QsCwewPwDBtCzKujLYN8MgGto5iMdqMjhkdghkuRea
 q8MU/8Um+5j5vUG7una0XgbijPwbD3PPAuVcfpBVpoABipSsew8L7jooZLlhKtWfz+Sc
 pFCKSSM5rqyvLzPfLwt4NmulG1RPS2a8rKdXFwQmSG83LTQLKZJe06sNZFsf23xWlPHx
 EwDg==
X-Forwarded-Encrypted: i=1;
 AL+hErHLy6YBoIIDAiNSiv3Zj1ndq86zRMVgsKog2is0kgvmlZWLR6lolChRK8RAmPs5cg7NcbN8FJA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF3vqNrFlArOWeAhPFW5y7iSEBecVZVNdpftdFWH0TqjUBatphu
 JWiYyJXMQH1M1NTJg46unPbPJHrM8ijsn6f40MqgJ9SFVhkZbAEczDgy
X-Gm-Gg: AZFdTZeq3WA25hiAg+ntRhLcmt77rhfI9tBBK64RLoNRlwtI/NmoKCNy+mB8AmMzyuZ
 wzk4ILIEWcIADSmjY89V8paGdDLbcPG/BXseVPUChGfIIxX3htAmhtzOJAfG5uWfJ6VnnZydN8b
 VPXcvhMrxSQTqQR/SUJgSXdHOOrB15n2X6JKCPTYdarvFGYLQ2k7PeXuqLZ6FiwiwekqtLqm11h
 XjlnlVGbb6fOjtAkla99fIS5kw9lfVyJYQercmFAqed3djYg5eekLFiLNmQrYBFMq0bbMdXKmlO
 0PKxUdP9Gz3BgF0GWhk/ElM193Ct2utVGvcfTQ9uI7+ejfmXAkBdtLCjlxNP14/1xu3wczQ1rfH
 dDlQHa3sUvOOsjI1+CjD4fDPE/4LQc/v1E2C9lXGOastvavBed45nwDpmhD9rse3v5bj9gT6ytc
 2J/paw4kUFJKWc7LMer/3l1qdOPC2rJxLIe15b8+tPjhlPwe3VjkAPUj8jTkFqkK8gGj6q7rYh6
 PlzthOuLMoONnggbSOA5PHfMFGDaOmbpQCYaDn72xZl7lJ3VhT9XE2Lq63rQOjXbRB2SQc3KWQw
 ALve85WNjyqNsvPo4Ebxwvy1EEC31UY/KUahP6bf/TBcRmvXjMT1A3T/ivDY4MvYzhUafcGXBe1
 y8tYWfCKX2cLlbZn2OPZi1RQ8bI+IyeT15zgW5Qa+z5T/ySA6YDzAv2eikcuNkN7dWYlKgqiXP7
 5addekLp1NrAKo4ydVrzLKOoD3ClglfB+kd63LkWyGA6a+zJ88Bu/xE6Y+6cPNvolT1xXeXk6C5
 CI=
X-Received: by 2002:a05:6820:2905:b0:6b6:93d6:afcd with SMTP id
 006d021491bc7-73ac49a28f7mr11026183eaf.26.1798330665697; 
 Sat, 26 Dec 2026 16:17:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm23389338a34.4.2026.12.26.16.17.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:17:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v10 00/17] crypto: allwinner: enable sun8i-ce FIT crypto
Date: Sat, 26 Dec 2026 17:17:19 -0700
Message-Id: <20261226-submit-ce-series-v2-v10-0-923fb363742a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33SzU7EIBAA4FfZcBbD/48n38N4oDDsYuxW226j2
 fTdhdYoqV0TLkOYb4bJXNEAfYIBPRyuqIcpDak754CSuwPyJ3c+Ak4hXyBGmCKaMDxcmjaN2AN
 eU/HEsHBaN1QTr4xHOfOth5g+FvbpeY1z2gv4sVDlxSkNY9d/LnUnVt79XyEfgmMMTjYQpHHx8
 di69HrvuxaVChOvDbtv8GxIQnVwxtsG/hiiMijfN8TSh4bgNZGNcVtD1saNPmQ2uBc0KhWEZGx
 rqMpgZt9Q2TDE05h/E6OTW0P/GubWX3SZh+XRByO0jWFrmNoQ+4Yp8wDLKBOcOiu2hv0xKKFq3
 7DZ8EyAEsG5jNXGvK5PD++XvJzj907N8xeSMOewugIAAA==
X-Change-ID: 20260702-submit-ce-series-v2-4a77b170c68c
To: Svyatoslav Ryhel <clamor95@gmail.com>, Ion Agorria <ion@agorria.com>, 
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 u-boot@lists.u-boot-project.org
Cc: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Thierry Reding <treding@nvidia.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, 
 Raymond Mao <raymondmaoca@gmail.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Philippe Reynes <philippe.reynes@softathome.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series enables Allwinner Crypto Engine backed FIT decryption and FIT
signature/hash validation for secure-boot flows on H6/H616-class boards,
covering both SPL and U-Boot proper.

The purpose is to use CE-backed AES, hash and ECDSA operations on H6/H616
instead of relying only on software crypto paths. Word-aligned ECB and CBC
decryption requests of at least 256 KiB use both the AES and RAES engines
in SPL and U-Boot proper. The AES child uses the same fixed-memory
scheduler for one or two engines. Each engine has two bounded descriptor
banks, so software can refill a retired bank while its peer remains in
flight. One fixed transfer object owns all scheduler state, and the parent
polls and retires each completion snapshot as one operation.

On an H616 with the CE at 300 MHz, U-Boot proper decrypted 64 MiB with
AES-256-CBC in 114 ms (561.4 MiB/s) and hashed 64 MiB with SHA-256 in
332 ms (192.8 MiB/s). Both times are medians of five runs with buffers
starting four bytes past a cacheline boundary. The median time for
'fdt checksign' to verify the P-256 FIT configuration signature was
16 ms over 11 runs.

At a high level this adds:

  - SPL driver-model crypto plumbing for AES and hash providers.
  - Driver-model provider selection for progressive hashing, so FIT
    configuration signatures can be hashed entirely by hardware in SPL.
  - RSA-local PKCS#1 v1.5 DigestInfo handling, keeping RSA metadata out of
    generic checksum descriptors and ECDSA-only SPL builds.
  - FIT decrypt-to-buffer support and SPL FIT cipher support, so SPL can
    decrypt an encrypted U-Boot proper FIT without allocating another full
    payload buffer.
  - A shared sun8i-ce parent driver with one exclusive task-session
    lifecycle, a cacheline-safe DMA mapping API, and one completion
    poll/retire path, plus AES, hash and ECDSA children for H6/H616.
  - Parallel AES/RAES processing for word-aligned ECB and CBC decryption
    requests of at least 256 KiB, using two fixed banks of ten task
    descriptors per engine and requesting completion only from each chain
    tail.
  - An H6/H616 ECDSA child for CE-backed FIT signature validation, plus
    common ECDSA curve-size handling and key-export cleanup for secp224r1,
    prime256v1, secp384r1 and secp521r1.
  - Driver-model AES and FIT hash-provider dispatch with software fallback
    for unsupported operations and hard-error propagation.

The AES child supports software-provided AES-128/192/256 keys in ECB and
CBC modes, including exact in-place operation. Word-aligned payload
middles use direct DMA regardless of cacheline alignment, while fixed
per-bank edge buffers isolate partial cachelines. Byte-unaligned payloads
use a fixed 64 KiB repack buffer. The hash child supports one-shot and
progressive CE MD5/SHA1/SHA256/SHA384/SHA512 operations. Progressive
contexts buffer partial blocks, retain the intermediate hardware state and
build final padding from the total message length. For byte-unaligned
input, each hash context allocates at most 128 KiB of repack storage
and reuses it across updates. The ECDSA child exposes the H6/H616 CE
ECC verifier through UCLASS_ECDSA.

The previously separate "crypto: hash: use DM providers from hash command"
prerequisite is now present in U-Boot main.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes v9 -> v10:
  - Rebase the series on U-Boot next
  - Use the upstream FIT property names for both IV sources and keep
    the IV length checks for each
  - Keep public-key export independent of the checksum algorithm by
    allocating hash and signature buffers only for signing and verification
  - Add Simon Glass's Reviewed-by tags for the Caliptra and Tegra fixes
  - Keep U-Boot proper's software hash provider out of hardware-only SPL
  - Track the host signature objects' checksum descriptor dependency
  - Route hash_block() through driver model when software is absent
  - Retain the RTC node only for SPL CE configurations
  - Reuse hash repack storage across progressive updates, using the
    existing padding buffer for small unaligned updates
  - Link to v9: https://patch.msgid.link/20261016-submit-ce-series-v2-v9-0-c24e64daafe9@gmail.com

Changes v8 -> v9:
  - Rebase onto current U-Boot main
  - Preserve the upstream FIT property-length and external-data bounds
    checks in the decrypt-to-buffer and SPL loading paths
  - Validate allocating AES decrypt requests before allocating the output,
    sharing the validation with the caller-supplied-buffer API
  - Reconcile with upstream P-521 and software ECDSA support. Preserve the
    32-bit-cell-padded public-key encoding and both P-521 algorithm names
  - Extend the curve tests to check exported coordinates and verify FIT
    signatures using those keys
  - Drop the ECDSA documentation changes; the existing format
    description remains correct with the preserved encoding
  - Leave existing ECDSA diagnostics and surrounding FIT formatting unchanged
  - Skip HACE for progressive hashing until it has a DMA-safe abort;
    leave its existing one-shot path unchanged
  - Require a non-ignored FIT payload hash for in-place decryption so
    retries cannot decrypt previously consumed ciphertext
  - Unwind partially bound CE children and enable device removal in SPL
  - Add a separate Caliptra fix ahead of progressive hash-provider
    selection: preserve fragmented and empty input streams, finalize empty
    messages and reject data-length overflow
  - Add a separate Tegra fix for AES-256 key sizes, engine failures and
    clock/reset lookup errors before software-key FIT decryption; require
    VDE resources only for BSEV, not BSEA
  - Clarify probe-error handling and operation fallback in the AES and FIT
    hash provider-selection descriptions, including which hash probe
    errors still permit software fallback
  - Link to v8: https://patch.msgid.link/20260814-submit-ce-series-v2-v8-0-fe9212431a94@gmail.com

Changes v7 -> v8:
  - Add an explicit progressive-hash abort operation and release provider
    contexts after update errors  (suggested by Simon Glass)
  - Add the progressive provider-selection and error-cleanup test omitted
    from v7
  - Enable DM_HASH in sandbox so provider-selection and progressive cleanup
    coverage runs in normal sandbox CI
  - Link to v7: https://patch.msgid.link/20260813-submit-ce-series-v2-v7-0-593fcd8479fd@gmail.com

Changes v6 -> v7:
  - Rebase onto current U-Boot main, which includes the separately submitted
    hash-command driver-model provider selection prerequisite
  - Move PKCS#1 v1.5 DigestInfo prefixes into the RSA verifier so generic
    checksum descriptors and ECDSA-only SPL builds carry no RSA metadata
  - Add generic progressive driver-model hash provider selection for FIT
    configuration signatures and hardware-only SPL hashing
  - Add progressive MD5, SHA-1, SHA-256, SHA-384 and SHA-512 operations to
    the CE hash driver, including partial-block buffering and retained
    intermediate state
  - Fold the CE progressive implementation into the initial hash-driver
    patch
  - Validate a clean Buildroot build, targeted sandbox provider tests and
    encrypted, signed SPL and U-Boot proper FIT boot on H616 hardware
  - Link to v6: https://patch.msgid.link/20260728-submit-ce-series-v2-v6-0-80c1f7daffa5@gmail.com

Changes v5 -> v6:
  - Drop stale AES-128 wording and return -EINVAL when the
    software AES provider has no selected key
    (suggested by Simon Glass)
  - Leave signed FIT metadata unchanged and require/verify a payload hash
    before unverified in-place decryption, so repeated loads fail before
    AES processes plaintext  (suggested by Simon Glass)
  - Return -ENOSYS from the allocating host decrypt stub
    (suggested by Simon Glass)
  - Add Reviewed-by tags from Simon Glass for hash-provider
    selection, software AES dispatch, and CE ECDSA/hash support
  - Send hash-command DM provider selection as a standalone prerequisite
    (suggested by Tom Rini)
  - Drop unrelated hash_digest_wd() indentation changes from that
    prerequisite
    (suggested by Tom Rini)
  - Add Reviewed-by from Tom Rini to the SPL DM AES patch
  - Document that no in-tree configuration relies on the old SPL hash
    object key
    (suggested by Tom Rini)
  - Preserve the existing fit_image_decrypt_data() declaration wrapping
  - Link to v5: https://patch.msgid.link/20260719-submit-ce-series-v2-v5-0-3c41f66d4522@gmail.com

Changes v4 -> v5:
  - Rebase on U-Boot main
  - Replace independently claimed channel and engine sessions with one
    exclusive parent session that tracks per-channel in-flight state,
    deadlines, completion and abort cleanup
  - Add one cacheline-safe DMA mapping API for AES, hash and ECDSA, with
    descriptor-address validation and complete-cacheline output ownership
  - Replace the separate one-shot, bounce and dual-CBC AES paths with one
    fixed-memory one/two-lane scheduler using two ten-task banks per lane
  - Use AES and RAES in parallel for word-aligned ECB and CBC decryption
    requests of at least 256 KiB, with fair refill from a shared cursor
  - Direct-map word-aligned cacheline-offset AES buffers using private
    per-bank edge cachelines, and use a fixed 64 KiB repack only for
    byte-unaligned buffers
  - Replace the payload-sized word-unaligned hash bounce with one
    continuation stream using 64 MiB direct chunks or a fixed 128 KiB
    repack buffer
  - Use the normal DM clock and reset lifecycle in SPL and U-Boot proper,
    select the required SPL dependencies and retain the pre-RAM DT nodes
  - Harden ECDSA input validation and use a cacheline-rounded
    private result mapping
  - Validate secure boot, every AES key size, AES-256 alignment and overlap
    cases, bounded hash streaming and every supported ECDSA curve on H616
  - Link to v4: https://patch.msgid.link/20260713-submit-ce-series-v2-v4-0-ff7edc705b8a@gmail.com

Changes v3 -> v4:
  - Enable CE ECDSA in SPL and U-Boot proper on both H6 and H616.
  - Validate FIT cipher metadata before accessing key parameters.
  - Rebase on U-Boot master.
  - Try all registered AES and hash providers, preserving hard provider
    errors and using software fallback only when no provider supports the
    operation.
  - Treat -EINVAL as a hard provider error and reserve fallback for
    explicitly unsupported operations.
  - Require SPL_OF_CONTROL for SPL FIT decryption and fix disabled AES
    stubs.
  - Correct AES-192/256 handling in the software DM provider and add
    provider, decrypt-input and in-place-decrypt sandbox tests.
  - Map SPL FIT destinations after post-processing determines the final
    size and size decompression mappings for the maximum output.
  - Exercise all supported ECDSA curve sizes in the host FIT signing test.
  - Fold per-channel task sessions and engine ownership into the CE parent.
  - Trim redundant CE scheduler state and checks, and derive each NIST
    curve's a = p - 3 parameter instead of storing duplicate constants.
  - Run CBC decrypts of at least 256 KiB across AES and RAES in SPL and
    U-Boot proper with double-buffered ten-descriptor chains and tail-only
    completion.
  - Support exact in-place and aligned-offset dual-engine CBC decrypt.
  - Submit ECDSA and hash work on their dedicated completion channels.
  - Add target-timed 64 MiB AES-256-CBC and SHA-256 hardware results.
  - Link to v3: https://patch.msgid.link/20260709-submit-ce-series-v2-v3-0-5017da8c9bef@gmail.com

Changes v2 -> v3:
  - Rebase on U-Boot master.
  - Add review tags from Svyatoslav Ryhel and Simon Glass.
  - Simplify the AES decrypt helper guard and validation flow.
  - Document the AES provider in-place CBC decrypt contract.
  - Tighten SPL encrypted-FIT buffer handling and error reporting.
  - Clean up the SPL DM hash fallback and Kconfig help text.
  - Link to v2: https://patch.msgid.link/20260702-submit-ce-series-v2-v2-0-ffda5bed58af@gmail.com

---
James Hilliard (17):
      cmd: aes: fix DM operation handling
      crypto: aes: allow DM AES in SPL
      crypto: hash: allow DM hash in SPL
      boot: image: try all DM hash providers
      lib: rsa: internalize PKCS#1 DigestInfo prefixes
      crypto: aspeed: preserve Caliptra hash update boundaries
      crypto: hash: support hardware-only progressive hashing
      crypto: aes: fix software key-size handling
      crypto: tegra: preserve AES key sizes and engine failures
      crypto: aes: add software-key provider dispatch
      boot: image: add FIT decrypt-to-buffer helper
      spl: fit: support encrypted payloads
      clk: sunxi: add H6/H616 CE gates and reset
      lib: ecdsa: support additional curve sizes
      crypto: allwinner: add sun8i-ce AES driver
      crypto: allwinner: add sun8i-ce ECDSA verifier
      crypto: allwinner: add sun8i-ce hash driver

 MAINTAINERS                                        |   1 +
 arch/arm/dts/sunxi-u-boot.dtsi                     |  16 +
 boot/Kconfig                                       |   9 +
 boot/image-cipher.c                                |  47 +-
 boot/image-fit.c                                   | 117 ++-
 boot/image-sig.c                                   |   8 -
 cmd/aes.c                                          |   8 +-
 common/hash.c                                      |  35 +-
 common/spl/spl_fit.c                               |  87 ++-
 configs/sandbox_defconfig                          |   1 +
 drivers/clk/sunxi/clk_h6.c                         |   5 +
 drivers/clk/sunxi/clk_h616.c                       |   5 +
 drivers/crypto/Kconfig                             |   2 +
 drivers/crypto/Makefile                            |   1 +
 drivers/crypto/aes/Kconfig                         |   8 +
 drivers/crypto/aes/aes-sw.c                        |  51 +-
 drivers/crypto/aes/aes-uclass.c                    |  73 ++
 drivers/crypto/allwinner/Kconfig                   |   3 +
 drivers/crypto/allwinner/Makefile                  |   3 +
 drivers/crypto/allwinner/sun8i-ce/Kconfig          | 163 +++++
 drivers/crypto/allwinner/sun8i-ce/Makefile         |   6 +
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-aes.c   | 809 +++++++++++++++++++++
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c  | 799 ++++++++++++++++++++
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-ecdsa.c | 382 ++++++++++
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c  | 501 +++++++++++++
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h       | 128 ++++
 drivers/crypto/aspeed/cptra_sha.c                  |  79 +-
 drivers/crypto/hash/Kconfig                        |  12 +
 drivers/crypto/hash/Makefile                       |   4 +-
 drivers/crypto/hash/hash-uclass.c                  |  44 +-
 drivers/crypto/hash/hash_sw.c                      |  20 +-
 drivers/crypto/tegra/tegra_aes.c                   | 114 ++-
 include/hash.h                                     |   3 +-
 include/image.h                                    |  40 +-
 include/u-boot/aes.h                               |  10 +
 include/u-boot/ecdsa.h                             |  22 +
 include/u-boot/fdt-libcrypto.h                     |   4 +-
 include/u-boot/hash.h                              |  32 +
 include/u-boot/sha1.h                              |   3 -
 include/u-boot/sha256.h                            |   3 -
 include/u-boot/sha512.h                            |   6 -
 include/uboot_aes.h                                |  90 ++-
 lib/Makefile                                       |   6 +-
 lib/aes/aes-decrypt.c                              | 110 ++-
 lib/ecdsa/Kconfig                                  |   2 +-
 lib/ecdsa/ecdsa-libcrypto.c                        | 139 ++--
 lib/ecdsa/ecdsa-verify.c                           |  26 +-
 lib/fdt-libcrypto.c                                |  60 +-
 lib/hash-checksum.c                                |  30 +-
 lib/mbedtls/Kconfig                                |   2 +-
 lib/mbedtls/sha1.c                                 |   5 -
 lib/mbedtls/sha256.c                               |   6 -
 lib/mbedtls/sha512.c                               |  12 -
 lib/rsa/rsa-verify.c                               |  67 +-
 lib/sha1.c                                         |   5 -
 lib/sha256.c                                       |   6 -
 lib/sha512.c                                       |  12 -
 test/dm/aes.c                                      | 258 +++++++
 test/dm/hash.c                                     | 211 ++++++
 test/lib/Makefile                                  |   3 +
 test/lib/test_aes_decrypt.c                        |  89 +++
 test/py/tests/test_fit_cipher.py                   | 118 +++
 test/py/tests/test_fit_ecdsa.py                    |  40 +-
 tools/Makefile                                     |   5 +
 tools/image-sig-host.c                             |  15 +-
 65 files changed, 4577 insertions(+), 404 deletions(-)
---
base-commit: 76e22b74997a8346a8b63cb51d92fb73041d01a3
change-id: 20260702-submit-ce-series-v2-4a77b170c68c

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

